# homebrew-tap

This repository is the Homebrew tap `aayush9029/tap`. It holds formulas for Aayush's CLI tools and casks for his macOS apps. Users run `brew tap aayush9029/tap`. Status: active.

## Layout

| Folder | Content |
|--------|---------|
| `Formula/<tool>.rb` | CLI tools. Most build from the GitHub tag tarball (`go build` for Go tools, `bin.install` for Bash tools). |
| `Casks/<app>.rb` | macOS apps. Each cask downloads a DMG or zip from GitHub Releases. |
| `skills/<tool>/SKILL.md` | An agent skill for a tool: name, description, install, options |
| `assets/<tool>.png` | The tool icon for the README |
| `README.md` | The Apps table and one Tools section for each formula |

## Commands

| Task | Command |
|------|---------|
| Audit a formula | `brew audit --strict aayush9029/tap/<tool>` |
| Install from the tap | `brew install aayush9029/tap/<tool>` |
| Install a cask | `brew install --cask aayush9029/tap/<app>` |
| Test a formula | `brew test aayush9029/tap/<tool>` |
| Get a tarball checksum | `curl -sL <url> \| shasum -a 256` |

## Rules

- To add or bump a CLI tool, load the `oss-cli-release` skill. It holds the release and formula steps.
- Each formula `test do` block runs `<tool> --version` and matches `version`. Keep that test in each new formula.
- When you add a formula, also add its README section, its `assets/<tool>.png`, and its `skills/<tool>/SKILL.md` when the tool has one.
- When you add a cask, add a row to the README Apps table in alphabetical order.
- A version bump changes only `version` (cask) or `url` (formula), plus `sha256`. Use a commit message such as `Bump <tool> to v<x.y.z>`.
- Set `livecheck` with `strategy :github_latest` and `depends_on arch:` / `depends_on macos:` in each cask, to match the app build.
