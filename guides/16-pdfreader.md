# pdfreader.nvim (read PDFs in Neovim)

**Intro:** Read and navigate PDF documents inside Neovim. In supported terminals it can render PDF pages as images; otherwise it falls back to text mode.

## Config highlights
- Loads on startup (`lazy = false`)
- Uses `folke/snacks.nvim` for image rendering
- Uses `nvim-telescope/telescope.nvim` for bookmarks/recent-book pickers
- Setup: `require("pdfreader").setup()`

## Requirements (for PDF rendering)
- A supported terminal with Kitty graphics protocol support:
  - [Kitty](https://github.com/kovidgoyal/kitty), or
  - [Ghostty](https://ghostty.org/)
- Neovim `>= 0.9`
- [ImageMagick](https://imagemagick.org/) (needs PDF support)
- [Ghostscript](https://ghostscript.com/) (used by ImageMagick for PDFs)
- [poppler-utils](https://poppler.freedesktop.org/) (provides PDF utilities like `pdftotext`/`pdfinfo` depending on setup)

If the terminal/image backend is not available, pdfreader.nvim can still work in text mode.

### Arch Linux package hints
```bash
sudo pacman -S imagemagick ghostscript poppler
```
(Also make sure you run Neovim inside Kitty or Ghostty for image rendering.)

## Usage
Open a PDF like any file:
```vim
:e ~/docs/paper.pdf
```
or start Neovim with a PDF path:
```bash
nvim ~/docs/paper.pdf
```

### Default page navigation / zoom keys (in PDF buffer)
- `n` — next page
- `p` — previous page
- `z` — zoom in
- `q` — zoom out
- `e` — reset zoom

### Useful commands
- `:PDFReader setViewMode standard` — render normal page images
- `:PDFReader setViewMode dark` — render dark-mode pages
- `:PDFReader setViewMode text` — text-only mode (no image rendering)
- `:PDFReader setPage 5` — jump to page 5
- `:PDFReader showToc` — show table of contents
- `:PDFReader addBookmark` — add bookmark (supports optional page/comment args)
- `:PDFReader showBookmarks` — pick bookmarks (Telescope)
- `:PDFReader showRecentBooks` — pick recent PDFs (Telescope)
- `:PDFReader redrawPage` — re-render current page
- `:PDFReader setAutosave on` / `off` — toggle autosave
- `:PDFReader saveState` / `:PDFReader clearState` — manage saved state

Command arguments support tab completion.

## Troubleshooting
- **PDF opens but no images render**: confirm you're running Neovim inside Kitty/Ghostty, and that `imagemagick`, `ghostscript`, and `poppler` are installed.
- **Only text mode works**: that usually means the terminal graphics backend isn't available/supported in the current terminal.
- Check `:messages` for pdfreader.nvim logs/errors.
- After adding the plugin, run `:Lazy sync` (or restart Neovim) to install it.
