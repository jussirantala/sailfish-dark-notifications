# AGENTS.md

## What this repo is

A Patchmanager patch for Sailfish OS that makes notification pop-up banners
dark (patches `NotificationPreview.qml` in `lipstick-jolla-home-qt5`).
Also installable without Patchmanager via `install.sh`.

## Layout

- `unified_diff.patch` – the patch itself (unified diff against the stock QML)
- `patch.json` – Patchmanager metadata
- `install.sh` / `uninstall.sh` – standalone installer/uninstaller (POSIX sh, need root)
- `README.md`, `LICENSE` (MIT), `screenshot.png`

## Testing

Never touch `/usr` on a dev machine. Use the `ROOT` override with a copy of the
target file in a temp tree:

```sh
ROOT=/tmp/dn-test sh install.sh
ROOT=/tmp/dn-test sh uninstall.sh
```

Also run `sh -n install.sh uninstall.sh` and `python3 -m json.tool patch.json`.
Enable the pre-commit hook that does the latter: `git config core.hooksPath .githooks`.

## Conventions

- Scripts must be POSIX `sh` (BusyBox ash compatible), no bashisms.
- Commit messages use [Conventional Commits](https://www.conventionalcommits.org/):
  - `feat: add --color option`
  - `fix: handle already-patched file`
  - `docs: clarify uninstall steps`
  - `chore: add pre-commit hook`
- Open a pull request against `main`; never push directly to `main`.
  Code owner review is required (see `.github/CODEOWNERS`).
