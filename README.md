# xcodelight.nvim

A light Neovim colorscheme that mirrors Xcode's light theme, with colors sampled from Xcode itself.

It started as a light counterpart to [xcodedark.nvim](https://github.com/fraeso/xcodedark.nvim) and works on its own: you don't need to install xcodedark.nvim.

## Screenshots

### Swift

![Swift code in Neovim with xcodelight](assets/swift.png)

### C

![C code in Neovim with xcodelight](assets/c.png)

## Features

- **Xcode's color roles**: system symbols in purple, your own symbols in green, declarations in blue and local variables in the text color.
- **Swift**: extra Treesitter captures for declarations, argument labels and initializers, plus semantic tokens from `sourcekit-lsp`.
- **C and C++**: the same color roles as Swift, using semantic tokens from `clangd`.
- **Plugin support**: Telescope, nvim-tree, gitsigns, bufferline, incline, lazygit, which-key, nvim-notify, snacks.nvim, blink.cmp and lualine.
- **Transparent background** (optional).

## Language support

For now, xcodelight is only tuned for these languages:

- Swift
- C and C++

JavaScript is planned. Other languages work too, with the theme's general colors, but they haven't been fine-tuned yet.

## Requirements

- Neovim 0.9 or later
- A terminal with true color support, and `termguicolors` enabled
- Recommended: Treesitter parsers and a language server for your languages

## Installation

With [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
  "SergioSanchezIglesias/xcodelight.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("xcodelight").setup({})
    vim.cmd.colorscheme("xcodelight")
  end,
}
```

With [LazyVim](https://www.lazyvim.org):

```lua
{
  { "SergioSanchezIglesias/xcodelight.nvim", lazy = true, opts = {} },
  { "LazyVim/LazyVim", opts = { colorscheme = "xcodelight" } },
}
```

## Configuration

Calling `setup()` is optional. These are the defaults:

```lua
require("xcodelight").setup({
  transparent = false, -- use the terminal's background
  terminal_colors = true, -- set the colors of :terminal
  color_overrides = {}, -- replace any color of the palette
  integrations = {
    telescope = true,
    nvim_tree = true,
    gitsigns = true,
    bufferline = true,
    incline = true,
    lazygit = true,
    which_key = true,
    notify = true,
    snacks = true,
    blink = true,
  },
})
```

`setup()` only stores the options, so call it before `:colorscheme xcodelight`.

With `transparent = true`, your terminal needs a light background.

### Changing colors

```lua
require("xcodelight").setup({
  color_overrides = {
    keyword = "#9B2393",
    comment = "#5D6C79",
  },
})
```

The color names are in [`lua/xcodelight/colors.lua`](lua/xcodelight/colors.lua). Some language-specific colors are defined in [`lua/xcodelight/groups/languages.lua`](lua/xcodelight/groups/languages.lua).

### lualine

xcodelight includes a [lualine](https://github.com/nvim-lualine/lualine.nvim) theme. With lualine's default `theme = "auto"` it is picked up automatically. To set it yourself:

```lua
require("lualine").setup({
  options = { theme = "xcodelight" },
})
```

### Swift projects

To tell your own symbols from Apple's, `sourcekit-lsp` needs to understand your project. For Xcode projects, generate a `buildServer.json` with [xcode-build-server](https://github.com/SolaWing/xcode-build-server) and build once in Xcode.

## Credits

xcodelight.nvim is based on [xcodedark.nvim](https://github.com/fraeso/xcodedark.nvim) by [fraeso](https://github.com/fraeso) (Austin Sofaer). Its structure, highlight groups and plugin integrations come from that project. If you want a dark theme to pair with this one, use it.

## License

[MIT](LICENSE)

This project is not affiliated with Apple. Xcode is a trademark of Apple Inc.
