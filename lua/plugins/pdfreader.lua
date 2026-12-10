-- Plugin: r-pletnev/pdfreader.nvim
-- Purpose: Read and navigate PDF files inside Neovim (image/text rendering, bookmarks, TOC).
return {
  "r-pletnev/pdfreader.nvim",
  -- Load on startup so PDF buffers/commands are ready.
  lazy = false,
  dependencies = {
    -- Image rendering backend used by pdfreader.nvim.
    "folke/snacks.nvim",
    -- Pickers for bookmarks and recent books.
    "nvim-telescope/telescope.nvim",
  },
  config = function()
    require("pdfreader").setup()
  end,
}
