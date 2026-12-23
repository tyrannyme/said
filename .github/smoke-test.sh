#!/bin/sh
# Runs a built said against an invented T3 Code database, in a home folder of its own.
# Usage: .github/smoke-test.sh path/to/said
set -eu

said="$(realpath "$1")"
HOME="$(mktemp -d)"
export HOME TZ=UTC
trap 'rm -rf "$HOME"' EXIT

# Without a database, it says where it looked.
if "$said" hours 2> "$HOME/error"; then echo "expected a failure without a database"; exit 1; fi
grep -qF "said: no T3 Code database at $HOME/.t3/userdata/statev2.sqlite" "$HOME/error"

mkdir -p "$HOME/.t3/userdata" "$HOME/.codex"
python3 - "$HOME/.t3/userdata/statev2.sqlite" <<'PY'
import json, sqlite3, sys

db = sqlite3.connect(sys.argv[1])
db.executescript("""
CREATE TABLE projection_projects (project_id TEXT, title TEXT);
CREATE TABLE orchestration_v2_projection_threads (thread_id TEXT, project_id TEXT, title TEXT);
CREATE TABLE orchestration_v2_projection_messages (thread_id TEXT, role TEXT, created_at TEXT, payload_json TEXT);
INSERT INTO projection_projects VALUES ('p', 'florist');
INSERT INTO orchestration_v2_projection_threads VALUES ('t', 'p', 'Contact page');
""")
for role, by, at, text in [
    ("user", "user", "2026-03-02T09:14:00.000Z", "Put the opening hours above the map."),
    ("assistant", "agent", "2026-03-02T09:16:00.000Z", "The opening hours are above the map now."),
    ("user", "user", "2026-03-05T16:40:00.000Z", "The opening hours are wrong on Sundays, we close at noon."),
]:
    db.execute("INSERT INTO orchestration_v2_projection_messages VALUES ('t', ?, ?, ?)",
               (role, at, json.dumps({"createdBy": by, "text": text})))
db.commit()
PY
echo '{"session_id":"s","ts":1772532000,"text":"Read the opening hours from a file"}' > "$HOME/.codex/history.jsonl"

"$said" "opening hours" | tee "$HOME/out"
cat > "$HOME/expected" <<'OUT'
 5 Mar 2026, 16:40  florist: Contact page
    The opening hours are wrong on Sundays, we close at noon.

 3 Mar 2026, 10:00  Codex
    Read the opening hours from a file

 2 Mar 2026, 09:14  florist: Contact page
    Put the opening hours above the map.

3 messages.
OUT
diff "$HOME/expected" "$HOME/out"
"$said" -a -p florist "opening hours" | grep -q "(agent)"
if "$said" "no such words" > /dev/null; then echo "expected exit status 1 when nothing is found"; exit 1; fi
echo "Smoke test passed."
