<p align="center"><img alt="said" src=".github/banner.png" width="1280"></p>

# said

Search the messages you typed to your agents in [T3 Code](https://t3.codes), newest first.

<p align="center">
  <a href="https://github.com/tyrannyme/said/actions/workflows/ci.yml"><picture><source media="(prefers-color-scheme: dark)" srcset="https://shieldcn.dev/github/tyrannyme/said/ci.svg?variant=outline&amp;size=sm&amp;font=geist&amp;mode=dark"><img alt="CI status" src="https://shieldcn.dev/github/tyrannyme/said/ci.svg?variant=outline&amp;size=sm&amp;font=geist&amp;mode=light"></picture></a>
  <a href="https://blood-lang.org"><picture><source media="(prefers-color-scheme: dark)" srcset="https://shieldcn.dev/badge/written%20in-Blood-F81D3B.svg?variant=secondary&amp;size=sm&amp;font=geist&amp;mode=dark"><img alt="Written in Blood" src="https://shieldcn.dev/badge/written%20in-Blood-F81D3B.svg?variant=secondary&amp;size=sm&amp;font=geist&amp;mode=light"></picture></a>
  <a href="LICENSE"><picture><source media="(prefers-color-scheme: dark)" srcset="https://shieldcn.dev/badge/license-MIT-71717A.svg?variant=secondary&amp;size=sm&amp;font=geist&amp;mode=dark"><img alt="MIT license" src="https://shieldcn.dev/badge/license-MIT-71717A.svg?variant=secondary&amp;size=sm&amp;font=geist&amp;mode=light"></picture></a>
</p>

You told an agent something last week, in one thread out of forty. This finds it:

```console
$ said "opening hours"
 5 Mar 2026, 16:40  florist: Contact page
    The opening hours are wrong on Sundays, we close at noon.

 3 Mar 2026, 10:00  Codex
    Read the opening hours from a file

 2 Mar 2026, 09:14  florist: Contact page
    Put the opening hours above the map.

3 messages.
```

It is free, it runs on your machine, and it only reads. It never writes to T3 Code's files and never uses the network.

## Install

For Linux on x86-64, with glibc 2.34 or newer (Ubuntu 22.04, Debian 12, Fedora 35 and later):

```sh
curl -fsSLO https://github.com/tyrannyme/said/releases/latest/download/said-linux-x86_64.tar.gz
tar -xzf said-linux-x86_64.tar.gz
install -Dm755 said-linux-x86_64/said ~/.local/bin/said
```

Each [release](https://github.com/tyrannyme/said/releases) also has a `checksums.txt`. It has only been tried on Linux, with T3 Code installed on the same machine.

## Use

| Command | Finds |
|---|---|
| `said opening hours` | messages with both words |
| `said "opening hours"` | messages with that phrase |
| `said -a "opening hours"` | what agents said too |
| `said -p florist "opening hours"` | only in projects or threads with that in their name |
| `said -n 50 "opening hours"` | up to 50 messages; the default is 10 |

Upper and lower case count as the same, for the letters A to Z. Your agents can run it too, which saves them asking you something you already answered.

## Where it looks

- **T3 Code's database**, `~/.t3/userdata/statev2.sqlite`. This is T3 Code's internal storage, not a public interface. An update to T3 Code can change it, and `said` will then stop working until it is updated too.
- **Codex's prompt history**, `~/.codex/history.jsonl`, if you have one. These show up as "Codex".

## Build it yourself

It is written in [Blood](https://blood-lang.org), a language in early pre-alpha. You need Blood 0.0.20 and Clang 16 or newer.

```sh
git clone https://github.com/tyrannyme/said.git
cd said
blood test
blood build --release -o said
```

## Contributing and security

See [CONTRIBUTING.md](CONTRIBUTING.md) for what fits and the checks to run. Report suspected vulnerabilities as [SECURITY.md](SECURITY.md) describes, not in a public issue.

## Licence

[MIT](LICENSE). `sqlite/` holds [SQLite](https://sqlite.org) 3.55.0, unmodified, which is in the public domain.
