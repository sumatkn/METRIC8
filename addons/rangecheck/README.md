# METRIC8: RangeCheck

**RangeCheck is retired. The [0.1.7-dev implementation](https://github.com/sumatkn/METRIC8/tree/5b86de59ce72f30474d9f761e16cf31be3441ef0/addons/rangecheck) is preserved separately. This directory contains the earlier proposal.** [Closeout](../../docs/CLOSEOUT.md)

**RangeCheck** is a confirmed METRIC8 suite addon for WoW: Forever. This page describes the original requirements.

It displays the player's effective attack-range status relative to their current target through one movable, scalable, themeable icon.

## Components

- **Icon:** Movable, scalable, themeable, configurable presentation.
- **Range Detection & Status:** Determines range and sends statuses for icon changes or overlays.
- **Profiles:** Applies class defaults with optional character overrides.
- **Theme packages:** Bundled Default plus optional external packages; users may override theme presentation defaults.

## Project sections

- [Requirements](docs/REQUIREMENTS.md)
- [Working memory](docs/MEMORY.md)
- [Distribution](dist/README.md)
- [Changelog](CHANGELOG.md)

`src/`, `assets/`, `docs/` and `dist/` are dedicated project areas. No code, artwork, distributable or in-game verification has been provided yet. Suite membership does not require a shared runtime.
