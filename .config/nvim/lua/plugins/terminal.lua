return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    config = function()
      require("toggleterm").setup({
        size = function(term)
          if term.direction == "horizontal" then
            return 15
          elseif term.direction == "vertical" then
            return vim.o.columns * 0.4
          end
        end,
        open_mapping = [[<C-`>]],  -- Ctrl+` для открытия/закрытия
        hide_numbers = true,
        shade_terminals = true,
        shading_factor = 2,
        start_in_insert = true,
        insert_mappings = true,
        terminal_mappings = true,
        persist_size = true,
        persist_mode = true,
        direction = "float",  -- "horizontal" | "vertical" | "float" | "tab"
        close_on_exit = true,
        shell = vim.o.shell,
        auto_scroll = true,
        float_opts = {
          border = "curved",  -- "single" | "double" | "shadow" | "curved"
          winblend = 0,
          highlights = {
            border = "Normal",
            background = "Normal",
          },
        },
      })

      -- Функция для создания терминала
      local Terminal = require("toggleterm.terminal").Terminal

      -- Горизонтальный терминал
      local horizontal_term = Terminal:new({
        direction = "horizontal",
        hidden = true,
      })

      function _HORIZONTAL_TOGGLE()
        horizontal_term:toggle()
      end

      -- Вертикальный терминал
      local vertical_term = Terminal:new({
        direction = "vertical",
        hidden = true,
      })

      function _VERTICAL_TOGGLE()
        vertical_term:toggle()
      end

      -- Плавающий терминал
      local float_term = Terminal:new({
        direction = "float",
        hidden = true,
      })

      function _FLOAT_TOGGLE()
        float_term:toggle()
      end

      -- Терминал с lazygit (если установлен)
      local lazygit = Terminal:new({
        cmd = "lazygit",
        direction = "float",
        hidden = true,
        float_opts = {
          border = "curved",
          width = function()
            return math.floor(vim.o.columns * 0.9)
          end,
          height = function()
            return math.floor(vim.o.lines * 0.9)
          end,
        },
      })

      function _LAZYGIT_TOGGLE()
        lazygit:toggle()
      end

      -- Хоткеи
      vim.keymap.set("n", "<C-`>", "<cmd>ToggleTerm<CR>", { desc = "Toggle terminal" })
      vim.keymap.set("n", "<leader>tf", "<cmd>lua _FLOAT_TOGGLE()<CR>", { desc = "Float terminal" })
      vim.keymap.set("n", "<leader>th", "<cmd>lua _HORIZONTAL_TOGGLE()<CR>", { desc = "Horizontal terminal" })
      vim.keymap.set("n", "<leader>tv", "<cmd>lua _VERTICAL_TOGGLE()<CR>", { desc = "Vertical terminal" })
      vim.keymap.set("n", "<leader>gg", "<cmd>lua _LAZYGIT_TOGGLE()<CR>", { desc = "LazyGit" })

      -- Выход из терминала в нормальный режим
      vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })
      vim.keymap.set("t", "<C-h>", [[<Cmd>wincmd h<CR>]], { desc = "Go to left window" })
      vim.keymap.set("t", "<C-j>", [[<Cmd>wincmd j<CR>]], { desc = "Go to lower window" })
      vim.keymap.set("t", "<C-k>", [[<Cmd>wincmd k<CR>]], { desc = "Go to upper window" })
      vim.keymap.set("t", "<C-l>", [[<Cmd>wincmd l<CR>]], { desc = "Go to right window" })
    end,
  },
}
