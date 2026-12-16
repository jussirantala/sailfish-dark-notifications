# sailfish-dark-notifications

Dark notification pop-up banners for Sailfish OS.

![Dark notification banner](screenshot.png)

## What it does

Makes notification pop-up banners always dark (light text on a dark,
highlight-tinted background).

## Why

In Sailfish OS 5.2 the notification banner deliberately uses the *opposite* of
the current ambience color scheme, so with a dark ambience the banners are
light. This patch to `NotificationPreview.qml` forces the light-on-dark scheme
and uses a dark background (`#202020` tinted 15% with the highlight color).

Tested on Sailfish OS 5.2 with `lipstick-jolla-home-qt5` 1.27.18.2.

## Install

### Patchmanager

Download this repo (or `patch.json` + `unified_diff.patch`) and install it via
Patchmanager (Settings → Patchmanager), then apply "Dark notification banners".

### install.sh

```sh
git clone https://github.com/jussirantala/sailfish-dark-notifications
cd sailfish-dark-notifications
sh install.sh                    # default background #202020
sh install.sh --color '#101820'  # custom background
```

The script needs root (it re-runs itself with `sudo`), backs up the original to
`NotificationPreview.qml.orig`, and is idempotent. Afterwards, as `defaultuser`
(not root), restart the home screen:

```sh
systemctl --user restart lipstick
```

Note: to change `--color` on an already patched system, run `uninstall.sh`
first.

## Uninstall

```sh
sh uninstall.sh
systemctl --user restart lipstick
```

Or disable the patch in Patchmanager.

## Compatibility

Tested on Sailfish OS 5.2 (`lipstick-jolla-home-qt5` 1.27.18.2). Other versions may
need the patch adjusted.

## Notes

- OS updates that replace `lipstick-jolla-home-qt5` overwrite manual edits;
  re-run `install.sh` after an update. If the file changed upstream the patch
  may no longer apply and the script will say so.
- `unified_diff.patch` contains a few context lines of Jolla's QML code, as any
  diff does. The patch is released under the MIT license; Jolla's code remains
  theirs.
- Use at your own risk.

## Contributing

Pull requests are welcome and go to `main` (no direct pushes). Use
[Conventional Commits](https://www.conventionalcommits.org/) for commit and PR
titles (`feat:`, `fix:`, `docs:`, `chore:`). Optional pre-commit checks
(`sh -n` and JSON validation): `git config core.hooksPath .githooks`. See
[AGENTS.md](AGENTS.md) for testing with `ROOT=/tmp/...`.

## Support

If you find this useful, you can support my work via the Sponsor button on
this repository.

## License

MIT
