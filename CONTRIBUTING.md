# Contributing to said

`said` does one thing: it finds messages you typed to your agents. It should stay small.

## What fits

- Fixes, above all when a T3 Code update changes its database.
- Reading the prompt history of another agent tool, if that tool keeps it in a file on your machine.
- Reports of how it runs on systems other than Linux.

Writing to T3 Code's files, using the network, and a graphical interface are out of scope. For anything large, open an issue first.

## Setup

You need Linux on x86-64, Clang 16 or newer, Python 3 for the smoke test, and Blood 0.0.20. `.github/install-blood.sh` installs that version of Blood with its own installer. `blood guide` explains the language.

- `main.blood`: reading, searching and printing messages.
- `db.blood`: the few SQLite calls it needs.
- `said_tests.blood`: the tests.
- `sqlite/`: SQLite's own source, unmodified. Don't edit it; replace it with a newer release from sqlite.org.

## The checks

CI runs these:

```sh
blood check
blood lint
blood test
blood build --release -o said
.github/smoke-test.sh ./said
```

The smoke test runs the program against an invented database in a temporary folder.

## Pull requests

Say what changed and why, and add a test when behaviour changes. **Never paste real output.** `said` prints private messages, so invent the examples in tests, issues and pull requests.

## Releases

Set the version in `package.blood`, commit, and push a matching tag such as `v0.1.0`. GitHub Actions builds the program and publishes it.

## Security

Do not open a public issue for a vulnerability. See [SECURITY.md](SECURITY.md).

## Licence

By contributing, you agree that your contributions are licensed under the [MIT licence](LICENSE).
