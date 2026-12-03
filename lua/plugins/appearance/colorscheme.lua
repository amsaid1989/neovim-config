return {
  {
    "uloco/bluloco.nvim",
    lazy = false, -- make sure we load this during startup if it is your main colorscheme
    priority = 1000, -- make sure to load this before all the other start plugins
    dependencies = {
      "rktjmp/lush.nvim",
    },
    -- config = function()
    --   -- load the colorscheme here
    --   vim.cmd([[colorscheme bluloco]])
    -- end,
  },
  {
    "heritage-themes/heritage-themes.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd.colorscheme("heritage-mughal-night")
    end,
  },
}
