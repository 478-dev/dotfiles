return {
  "akinsho/bufferline.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    require("bufferline").setup({
      options = {
        mode = "buffers",
        diagnostics = "nvim_lsp",
        offsets = {
          {
            filetype = "NvimTree",
            text = "File Explorer",
            highlight = "Directory",
            separator = true,
          },
        },
        modified_icon = "●",
        buffer_close_icon = "",
        close_icon = "",
      },
    })
    vim.keymap.set("n", "<S-l>", "<cmd>bnext<CR>")
    vim.keymap.set("n", "<S-h>", "<cmd>bprev<CR>")
  end,
}
