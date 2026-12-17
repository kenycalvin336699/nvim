local env = require("config.env")

-- HTML / CSS tooling. Everything here degrades quietly if npm/mason is missing.
local specs = {
  -- Auto-close and auto-rename HTML tags (<div| -> <div></div>, rename one, other follows)
  {
    "windwp/nvim-ts-autotag",
    event = { "BufReadPre", "BufNewFile" },
    opts = {},
  },

  -- Colour preview for hex / rgb / hsl / named colours (and tailwind classes) in CSS & HTML
  {
    "brenoprata10/nvim-highlight-colors",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      render = "background", -- "background" | "foreground" | "virtual"
      enable_named_colors = true,
      enable_tailwind = true,
    },
  },

  -- Live browser preview with auto-reload (pure Lua, no npm needed)
  {
    "brianhuster/live-preview.nvim",
    cmd = { "LivePreview" },
    keys = {
      { "<leader>ps", "<cmd>LivePreview start<cr>", desc = "Live preview: start" },
      { "<leader>pc", "<cmd>LivePreview close<cr>", desc = "Live preview: close" },
    },
  },

  -- Prettier formatting for html/css (used by <leader>cf, falls back to the LSP)
  {
    "stevearc/conform.nvim",
    cmd = { "ConformInfo" },
    opts = {
      formatters_by_ft = {
        html = { "prettier" },
        css = { "prettier" },
        scss = { "prettier" },
        less = { "prettier" },
        javascript = { "prettier" },
        json = { "prettier" },
      },
      default_format_opts = { lsp_format = "fallback" },
    },
  },
}

-- Let Mason install prettier (needs npm)
if env.use_mason and env.has("npm") then
  table.insert(specs, {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "mason-org/mason.nvim" },
    opts = { ensure_installed = { "prettier" } },
  })
end

return specs
