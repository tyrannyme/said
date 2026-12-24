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

**Linux** on x86-64, with glibc 2.34 or newer (Ubuntu 22.04, Debian 12, Fedora 35 and later):

```sh
curl -fsSLO https://github.com/tyrannyme/said/releases/latest/download/said-linux-x86_64.tar.gz
tar -xzf said-linux-x86_64.tar.gz
install -Dm755 said-linux-x86_64/said ~/.local/bin/said
```

**Mac** with Apple silicon (not Intel), on macOS 15 or newer:

> The Mac download of 0.2.0 isn't up yet. GitHub is short on Macs to build it on.

```sh
curl -fsSLO https://github.com/tyrannyme/said/releases/latest/download/said-macos-arm64.tar.gz
tar -xzf said-macos-arm64.tar.gz
mkdir -p ~/.local/bin && cp said-macos-arm64/said ~/.local/bin/
```

If your terminal then can't find `said`, add `export PATH="$HOME/.local/bin:$PATH"` to `~/.zshrc` and open a new one.

**Windows** 10 or 11, 64-bit, in PowerShell:

```powershell
curl.exe -fsSLO https://github.com/tyrannyme/said/releases/latest/download/said-windows-x86_64.zip
Expand-Archive said-windows-x86_64.zip .
Copy-Item said-windows-x86_64\said.exe $env:LOCALAPPDATA\Microsoft\WindowsApps
```

The last line uses a folder where Windows already looks for programs. Any other folder on your `PATH` works too.

`said` isn't signed, so your system can't tell who made it. The commands above normally run without a warning. If you download it with a browser instead, macOS and Windows may block it. To allow it, run one of these on the unpacked program:

- Mac: `xattr -d com.apple.quarantine said`
- Windows: `Unblock-File said.exe`

Windows' Smart App Control, if you have it on, can block unsigned programs either way. Each [release](https://github.com/tyrannyme/said/releases) has a `checksums.txt` to check your download against.

`said` needs T3 Code's data on the same machine. It has been used with a real T3 Code on Linux and Windows 11, and on a Mac only with an invented database.

## Use

| Command | Finds |
|---|---|
| `said opening hours` | messages with both words |
| `said "opening hours"` | messages with that phrase |
| `said -a "opening hours"` | what agents said too |
| `said -p florist "opening hours"` | only in projects or threads with that in their name |
| `said -n 50 "opening hours"` | up to 50 messages; the default is 10 |

Upper and lower case count as the same, for the letters A to Z. Your agents can run it too, which saves them asking you something you already answered.

In Windows PowerShell, accents can break when you pipe the output or save it. Run `[Console]::OutputEncoding = [Text.Encoding]::UTF8` first.

## Where it looks

In your home folder, on every system:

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

That works on Linux and Macs. Blood 0.0.20 has no Windows version to download, so `said.exe` starts on Linux and is finished on Windows: see [CONTRIBUTING.md](CONTRIBUTING.md#windows).

## Contributing and security

See [CONTRIBUTING.md](CONTRIBUTING.md) for what fits and the checks to run. Report suspected vulnerabilities as [SECURITY.md](SECURITY.md) describes, not in a public issue.

## Licence

[MIT](LICENSE). `sqlite/` holds [SQLite](https://sqlite.org) 3.55.0, unmodified, which is in the public domain.
