# Contributing to said

`said` does one thing: it finds messages you typed to your agents. It should stay small.

## What fits

- Fixes, above all when a T3 Code update changes its database.
- Reading the prompt history of another agent tool, if that tool keeps it in a file on your machine.
- Reports of how it runs on a Mac with a real T3 Code.

Writing to T3 Code's files, using the network, and a graphical interface are out of scope. For anything large, open an issue first.

## Setup

You need Linux on x86-64 or a Mac with Apple silicon, Clang 16 or newer, Python 3 for the smoke test, and Blood 0.0.20. `.github/install-blood.sh` installs that version of Blood with its own installer. `blood guide` explains the language.

- `main.blood`: reading, searching and printing messages.
- `db.blood`: the few SQLite calls it needs.
- `said_tests.blood`: the tests.
- `sqlite/`: SQLite's own source, unmodified. Don't edit it; replace it with a newer release from sqlite.org.

## The checks

CI runs these on Linux, and all but the first two on a Mac:

```sh
blood check
blood lint
blood test
blood build --release -o said
.github/smoke-test.sh ./said
```

The smoke test runs the program against an invented database in a temporary folder.

### Windows

Blood 0.0.20 has no Windows version to download, so CI builds `said.exe` in two steps. On Linux, Blood writes the program as LLVM code for Windows:

```sh
BLOOD_CPU=generic blood build --release --emit ir --target x86_64-pc-windows-msvc -o ir
```

Then on Windows, in Git Bash, with Clang and Microsoft's C++ build tools:

```sh
.github/build-windows.sh ir
.github/smoke-test.sh ./said.exe
```

The unit tests don't run on Windows, only the smoke test.

## Pull requests

Say what changed and why, and add a test when behaviour changes. **Never paste real output.** `said` prints private messages, so invent the examples in tests, issues and pull requests.

## Releases

Set the version in `package.blood`, commit, and push a matching tag such as `v0.2.0`. GitHub Actions builds and tries the program on every system, then publishes it. If one of them fails, nothing is published.

## Security

Do not open a public issue for a vulnerability. See [SECURITY.md](SECURITY.md).

## Licence

By contributing, you agree that your contributions are licensed under the [MIT licence](LICENSE).
