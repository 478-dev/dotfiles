return {
  {
    "Mofiqul/vscode.nvim",
    priority = 1000,
    config = function()
      local c = require('vscode.colors').get_colors()
      require('vscode').setup({
        transparent = false,
        italic_comments = true,
        underline_links = true,
        disable_nvimtree_bg = true,
        
        color_overrides = {
          vscLineNumber = '#858585',
        },
        
        group_overrides = {
          Cursor = { fg = c.vscDarkBlue, bg = c.vscLightGreen, bold = true },
        }
      })
      vim.cmd.colorscheme "vscode"
    end,
  },
  {
    "nvim-tree/nvim-web-devicons",
    config = function()
      require("nvim-web-devicons").setup({
        override = {
          js = { icon = "", color = "#f1e05a", name = "Js" },
          ts = { icon = "", color = "#519aba", name = "Ts" },
          jsx = { icon = "", color = "#519aba", name = "Jsx" },
          tsx = { icon = "", color = "#519aba", name = "Tsx" },
          json = { icon = "", color = "#cbcb41", name = "Json" },
          html = { icon = "", color = "#e34c26", name = "Html" },
          css = { icon = "", color = "#563d7c", name = "Css" },
          scss = { icon = "", color = "#cc6699", name = "Scss" },
          python = { icon = "", color = "#3572A5", name = "Python" },
          py = { icon = "", color = "#3572A5", name = "Py" },
          lua = { icon = "", color = "#51a0cf", name = "Lua" },
          vim = { icon = "", color = "#019833", name = "Vim" },
          md = { icon = "", color = "#519aba", name = "Markdown" },
          yaml = { icon = "", color = "#6d8086", name = "Yaml" },
          yml = { icon = "", color = "#6d8086", name = "Yml" },
          toml = { icon = "", color = "#6d8086", name = "Toml" },
          go = { icon = "", color = "#00ADD8", name = "Go" },
          rust = { icon = "", color = "#dea584", name = "Rust" },
          rs = { icon = "", color = "#dea584", name = "Rs" },
          c = { icon = "", color = "#555555", name = "C" },
          cpp = { icon = "", color = "#f34b7d", name = "Cpp" },
          java = { icon = "", color = "#b07219", name = "Java" },
          sh = { icon = "", color = "#4d5a5e", name = "Sh" },
          zsh = { icon = "", color = "#89e051", name = "Zsh" },
          fish = { icon = "", color = "#4d5a5e", name = "Fish" },
          docker = { icon = "", color = "#0db7ed", name = "Docker" },
          dockerfile = { icon = "", color = "#0db7ed", name = "Dockerfile" },
          git = { icon = "", color = "#F14C28", name = "GitLogo" },
          [".gitignore"] = { icon = "", color = "#F14C28", name = "GitIgnore" },
          [".gitattributes"] = { icon = "", color = "#F14C28", name = "GitAttributes" },
          [".gitmodules"] = { icon = "", color = "#F14C28", name = "GitModules" },
        },
        variant = "dark",
        default = true,
      })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = { "python", "lua", "javascript", "typescript", "rust", "go", "c" },
        highlight = { enable = true },
        indent = { enable = true },
      })
    end,
  },
}
