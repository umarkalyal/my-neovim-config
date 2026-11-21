# Window Resize (Splits)

**Intro:** Neovim resizes windows/splits (not buffers). This config includes simple keymaps for changing the current window width.

## Keymaps (from `lua/config/keymaps.lua`)
- `<M-=>` (Alt+=) — increase current window width by 2 columns
- `<M-->` (Alt+-) — decrease current window width by 2 columns

## Built-in Neovim alternatives
If your terminal/OS intercepts keys like `Ctrl+w`, you can use commands:
- `:vertical resize +5` — increase width
- `:vertical resize -5` — decrease width
- `:vertical resize 80` — set exact width
- `:resize +5` / `:resize -5` — change height

Default Neovim window-resize keys (when `Ctrl+w` reaches Neovim):
- `<C-w>>` / `<C-w><` — width
- `<C-w>+` / `<C-w>-` — height
- `<C-w>=` — equalize sizes

## Note
If `Ctrl+w` opens another app (like WPS Office), that’s an OS/global shortcut interception, not a Neovim config issue. Use the Alt mappings or `:vertical resize` commands instead.
