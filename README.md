# kasumi.nvim 💮

A Neovim colorscheme written in Lua, with a muted palette of dusty pinks,
sages and greys on a near-black background.

![kasumi.nvim in Astro, CSS, Rust and Go][preview]

## Features

- Editor, syntax, Treesitter and LSP semantic token highlights
- Plugin highlights for gitsigns, nvim-cmp, telescope,
  nvim-treesitter-context, nvim-dap, neotest, mason, kulala and vim-dadbod-ui
- The 16 terminal colors set inside Neovim, so `:terminal` matches the theme
- Matching themes for Ghostty, WezTerm, tmux, git, delta, fzf, eza,
  powerlevel10k and zsh syntax highlighting, in [extras](#extras)

## Requirements

Neovim 0.10 or newer and a truecolor terminal. `vim.pack` needs Neovim 0.12.

## Installation

With `vim.pack`, the plugin manager built into Neovim 0.12 and newer:

```lua
vim.pack.add({ 'https://github.com/ryanjayleyva/kasumi.nvim' })
vim.cmd.colorscheme('kasumi')
```

With [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
  'ryanjayleyva/kasumi.nvim',
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd.colorscheme('kasumi')
  end,
}
```

## Options

Call `setup` before loading the colorscheme. These are the defaults:

```lua
require('kasumi').setup({
  -- Use the terminal background instead of the theme background
  transparent = false,
  -- Retint the palette, see Hooks
  on_colors = function(colors) end,
  -- Change or add highlight groups, see Hooks
  on_highlights = function(groups, colors) end,
})
```

Invalid option types raise an error at `setup`. Calling `setup` while kasumi is
the active colorscheme reloads it.

### Transparent background

Set `transparent = true` before loading the colorscheme.

With `vim.pack`:

```lua
vim.pack.add({ 'https://github.com/ryanjayleyva/kasumi.nvim' })
require('kasumi').setup({ transparent = true })
vim.cmd.colorscheme('kasumi')
```

With lazy.nvim:

```lua
{
  'ryanjayleyva/kasumi.nvim',
  lazy = false,
  priority = 1000,
  config = function()
    require('kasumi').setup({ transparent = true })
    vim.cmd.colorscheme('kasumi')
  end,
}
```

The editor, winbar and selected tab then use your terminal's background, so
set the opacity or blur in the terminal itself. Floating windows, the
statusline and the treesitter-context bar stay opaque.

### Hooks

`on_colors` runs first and receives a copy of the palette, so changing it never
touches the shared one. Every group is then built from the changed colors.
The fields are the names in the [palette](#palette) tables.

```lua
require('kasumi').setup({
  on_colors = function(colors)
    colors.background = '#101014'
    colors.rose = '#e0b4b4'
  end,
})
```

`on_highlights` runs last and receives the table of every group, keyed by
name, plus the colors. Each value is a `nvim_set_hl` definition. Change a
group, replace it, or add your own:

```lua
require('kasumi').setup({
  on_highlights = function(groups, colors)
    groups.Comment = { fg = colors.foreground_soft, italic = true }
    groups.CursorLine = { bg = colors.background_selection }
    groups.MyPluginTitle = { link = 'Title' }
  end,
})
```

For autocompletion on `colors` and `groups`, the `kasumi.Colors` and
`kasumi.Config` types are annotated for lua-language-server. See `:help kasumi`
for the full reference.

## Palette

The editor colors reuse the base colors where they can. Only the
backgrounds and the soft foreground are new.

### Base colors (ANSI 0-15)

These also set the `:terminal` colors inside Neovim. They are defined in
`lua/kasumi/colors.lua`.

| Index | Name       | Color     |
| ----- | ---------- | --------- |
| 0     | black      | `#040406` |
| 1     | rose       | `#dbaeaf` |
| 2     | sage       | `#babca7` |
| 3     | blush      | `#dcb2ac` |
| 4     | aqua       | `#9cbeba` |
| 5     | mauve      | `#ccb6bf` |
| 6     | jade       | `#75a894` |
| 7     | grey       | `#818783` |
| 8     | charcoal   | `#1e1d24` |
| 9     | rose_light | `#d7bebd` |
| 10    | cream      | `#dbd4c9` |
| 11    | peach      | `#dbbfaf` |
| 12    | mist       | `#b3c2c9` |
| 13    | lavender   | `#cac1c7` |
| 14    | sage_light | `#b5c4b8` |
| 15    | silver     | `#d3cdca` |

### Editor colors

| Role             | Color     | Variable      |
| ---------------- | --------- | ------------- |
| background       | `#181818` | ink           |
| background_panel | `#121212` | ink_darker    |
| background_popup | `#1d1d1d` | ink_popup     |
| subtle           | `#1e1d24` | charcoal      |
| selection        | `#2c2c2c` | ink_selection |
| foreground       | `#d3cdca` | silver        |
| foreground_soft  | `#969995` | ash           |
| foreground_muted | `#818783` | grey          |
| border           | `#1e1d24` | charcoal      |

## Extras

The `extras` folder has the same colors for other tools. Each file starts with
a comment that says where to copy it and what to add to your config.

- [Ghostty][]: `extras/ghostty/kasumi`
- [Rex][]: `extras/rex/kasumi`
- [WezTerm][]: `extras/wezterm/kasumi.toml` or `extras/wezterm/kasumi.lua`
- [tmux][]: `extras/tmux/kasumi.tmux`
- [git][]: `extras/git/.gitconfig`
- [delta][]: `extras/delta/kasumi.gitconfig`
- [fzf][] in zsh: `extras/fzf/kasumi.zsh`
- [eza][] in zsh: `extras/zsh/kasumi-eza.zsh`
- [powerlevel10k][]: `extras/zsh/kasumi-p10k.zsh`
- zsh-syntax-highlighting and zsh-autosuggestions:
  `extras/zsh/kasumi-syntax.zsh`

The git file is not sourced like the others. Copy its sections into your
`~/.gitconfig`. It colors `git status`, `git branch`, `git diff` and the
`git log --decorate` labels. git can only name the 16 terminal colors, which
follow your terminal palette and can't give kasumi's exact shades, so the file
uses hex and needs a truecolor terminal.

The delta file is also a gitconfig, but it is separate from the git colors so
you can use either one. Include it from your `~/.gitconfig`, where it sets delta
as the git pager and styles it with the palette's backgrounds and the same
added, removed and hunk colors as above:

```ini
[include]
  path = ~/.config/delta/kasumi.gitconfig
```

It highlights code with delta's `ansi` theme, which uses your terminal's 16
colors, so it needs the kasumi theme in your terminal, and a truecolor terminal
for the exact hex.

The fzf file sets `FZF_DEFAULT_OPTS` with the same layout options and a kasumi
color for every part of the picker. Source it from your `~/.zshrc`, after any
other `FZF_DEFAULT_OPTS` you set, since it appends to the variable:

```zsh
source ~/.config/fzf/kasumi.zsh
```

The powerlevel10k file sets the prompt colors, but not the git segment. The
default `~/.p10k.zsh` hardcodes those colors in `my_git_formatter`, so edit that
function by hand. In `~/.p10k.zsh`, replace the colors in the first block of
`my_git_formatter`, the one commented `green foreground`, with the lines in the
comment at the top of `extras/zsh/kasumi-p10k.zsh`. The `.gitconfig` color
settings don't affect the prompt.

[Rex] uses the same format as Ghostty, so import `extras/rex/kasumi` there to
use kasumi.

## Contributing

The extras are generated from `lua/kasumi/colors.lua`, so edit the palette and
never the generated files. Then run this with Neovim 0.10 or newer:

```sh
make extras
```

Run `make extras-check` to list any generated file that is out of date without
writing, and `make test` to run the tests. `make lint` runs `stylua --check`
and `lua-language-server --check`, so install both first.

The palette tables above are written by hand. A test fails if a color in
`colors.lua` is missing from this README, so update them with the palette.

## License

Released under the [Apache License 2.0](LICENSE).

[Ghostty]: https://ghostty.org
[Rex]:
  https://www.superlogical.com/updates/public-testing-beginning
[WezTerm]: https://wezterm.org
[tmux]: https://github.com/tmux/tmux
[git]: https://git-scm.com
[delta]: https://github.com/dandavison/delta
[fzf]: https://github.com/junegunn/fzf
[eza]: https://github.com/eza-community/eza
[powerlevel10k]: https://github.com/romkatv/powerlevel10k
[preview]: assets/kasumi-preview-astro-css-rust-go.webp
