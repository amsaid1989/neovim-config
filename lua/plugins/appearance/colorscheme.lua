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
      vim.api.nvim_create_autocmd("ColorScheme", {
        pattern = "heritage-mughal-night",
        callback = function()
          -- Default value: #5A4A20
          local searchBg = "#9D8D63"

          local function mix(a, b, t)
            local out = {}
            for i = 2, 7, 2 do
              local av = tonumber(a:sub(i, i + 1), 16)
              local bv = tonumber(b:sub(i, i + 1), 16)
              out[#out + 1] = string.format("%02X", math.floor(av + (bv - av) * t + 0.5))
            end
            return "#" .. table.concat(out)
          end

          local bg = "#1D1A16" -- Mughal Night background

          vim.api.nvim_set_hl(0, "Search",     { bg = mix(bg, searchBg, 0.5) })
          vim.api.nvim_set_hl(0, "Substitute", { bg = mix(bg, searchBg, 0.5) })
          vim.api.nvim_set_hl(0, "CurSearch",  { fg = "#EDE4D0", bg = searchBg, bold = true })
          vim.api.nvim_set_hl(0, "IncSearch",  { fg = "#EDE4D0", bg = searchBg, bold = true })

          -- WhiteSpace color
          -- Default value: #28241E
          vim.api.nvim_set_hl(0, "WhiteSpace", { fg = "#39352F" })
        end,
      })

      vim.cmd.colorscheme("heritage-mughal-night")
    end,
  },
}
