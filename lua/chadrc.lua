-- This file needs to have same structure as nvconfig.lua 
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :( 

---@type ChadrcConfig
local M = {}

M.base46 = {
	theme = "doomchad",
  transparency = true,
	hl_override = {
		Comment = { italic = true },
		["@comment"] = { italic = true },
	},
}

M.nvdash = { load_on_startup = true}
M.ui = {
      tabufline = {
         lazyload = false
     },
  cmp = {
    style = "atom_colored",
    icons_left = true,
    icons = true,
  },
  statusline = {
    enabled = true,
    theme = "minimal",
    separator_style = "arrow"
  },
  telescope = {
    style = "borderless"
  }
}
M.lsp = {
  signature= true,
}
M.colorify = {
  enabled = true,
  mode = "bg"
}

return M
