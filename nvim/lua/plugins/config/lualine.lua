-- Get Git path of current file
local filename_custom = require("lualine.custom_component.filename")

-- vim.g.gitblame_display_virtual_text = 0 -- Disable virtual text
-- local git_blame = require("gitblame")

require("lualine").setup({
	options = {
		icons_enabled = true,
		theme = "catppuccin-nvim",
		component_separators = { left = "", right = "" },
		section_separators = { left = "", right = "" },
		disabled_filetypes = {
			"gitcommit",
		},
		always_divide_middle = true,
		globalstatus = true,
	},
	sections = {
		lualine_a = {
			{ "mode", separator = { left = "", right = "" } },
		},
		lualine_b = { filename_custom },
		lualine_c = {
			"diagnostics",
			"diff",
		},
		lualine_y = { "branch", "progress" },
		lualine_z = {
			{ "location", separator = { left = "", right = "" } },
		},
	},
	inactive_sections = {
		lualine_a = {},
		lualine_b = {},
		lualine_c = { "filename" },
		lualine_x = { "location" },
		lualine_y = {},
		lualine_z = {},
	},
	tabline = {},
	-- winbar = { lualine_a = { navic_winbar } },
	extensions = {},
})
