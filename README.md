# nvim-utilitarian

Minimal Neovim configuration based on [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim), adapted to the **Utilitarian** design system.

## Design principles

Follows the Utilitarian system from [erickgonzalesdev/design-system](https://github.com/erickgonzalesdev/design-system):

- Hard edges, no shadows, no soft radii
- Maximum contrast on pure black (`#000000`)
- Pure primary terminal palette (bright red, green, yellow, blue, magenta, cyan)
- Bitmap-like clarity and integer-pixel thinking
- Functional hierarchy over decoration

## What's included

Core essentials from kickstart.nvim (Treesitter, LSP + Mason, completion, Telescope, gitsigns, which-key, mini.nvim modules) plus a custom high-contrast **utilitarian** colorscheme.

Nothing more.

## Installation

```bash
# Linux / macOS
git clone https://github.com/erickgonzalesdev/nvim-utilitarian.git "${XDG_CONFIG_HOME:-$HOME/.config}"/nvim

# Windows (PowerShell)
git clone https://github.com/erickgonzalesdev/nvim-utilitarian.git "$env:LOCALAPPDATA\nvim"
```

Then run `nvim`. Plugins install automatically via `vim.pack`.

## Requirements

Same as kickstart.nvim: latest stable or nightly Neovim, `git`, `make`, `unzip`, a C compiler, and ideally `ripgrep` + `fd`.

## Colorscheme

The pure-primary palette is defined in `lua/utilitarian/colorscheme.lua`. It can be extended or swapped for the refined primary variant if desired.

## Credits

- Base: [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim)
- Design system: [Utilitarian](https://github.com/erickgonzalesdev/design-system/tree/main/utilitarian)
