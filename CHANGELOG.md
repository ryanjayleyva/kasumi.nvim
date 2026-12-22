# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/).

## [Unreleased]

## [0.1.0] - 2026-12-22

The code was restructured into the layout of a mature single-theme colorscheme.
Every highlight and every generated extra keeps its color, and a snapshot test
checks that.

### Added

- `on_colors` hook to retint the palette, and `on_highlights` hook to change or
  add highlight groups by name.
- Option validation in `setup()`.
- `:checkhealth kasumi` and `:help kasumi`.
- Tests with mini.test, including a highlight snapshot and checks that the
  extras and the README palette tables are up to date.
- `make test`, `make lint`, `make extras` and `make extras-check`.
- GitHub Actions CI and a LuaLS configuration.

### Changed

- The palette is one table in `lua/kasumi/colors.lua`, replacing
  `lua/kasumi/palette.lua`.
- Highlight groups are name-keyed tables under `lua/kasumi/groups/`, and a
  group defined in two modules is an error.
- `load()` sets `background` to `dark`, so the theme is correct when
  `&background` was `light`.
- The extras generators moved from `scripts/` to `lua/kasumi/extra/`. The only
  change to the generated files is the header comment.
- The README palette tables are written by hand and show hex values.
- Neovim 0.10 is the minimum version. Older versions get a warning.

### Removed

- `scripts/build-extras.lua`, the README generator and `assets/swatches/`.
- `require('kasumi.palette').color_names`.

[Unreleased]: https://github.com/ryanjayleyva/kasumi.nvim/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/ryanjayleyva/kasumi.nvim/releases/tag/v0.1.0
