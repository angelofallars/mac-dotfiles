local function hl_bg(name)
	return vim.api.nvim_get_hl(0, { name = name }).bg
end

local base_minus_1 = "#262637"

local C = require("catppuccin.palettes").get_palette("mocha")

require("catppuccin").setup({
	flavour = "mocha", -- latte, frappe, macchiato, mocha
	background = { -- :h background
		light = "latte",
		dark = "mocha",
	},
	transparent_background = true, -- set to false to prevent black bg in nvim-notify
	show_end_of_buffer = false, -- show the '~' characters after the end of buffers
	term_colors = false,
	dim_inactive = {
		enabled = false,
		shade = "dark",
		percentage = 0.15,
	},
	no_italic = false, -- Force no italic
	no_bold = false, -- Force no bold
	styles = {
		comments = {
			"italic",
		},
		conditionals = {
			-- "italic"
		},
		loops = {
			-- "italic"
		},
		functions = {
			-- "italic",
		},
		keywords = {
			-- "italic",
		},
		strings = {
			-- "italic",
		},
		variables = {
			-- "italic",
		},
		numbers = {
			-- "italic",
		},
		booleans = {
			-- "italic",
		},
		properties = {
			-- "italic",
		},
		types = {
			"italic",
		},
		operators = {
			-- "italic",
		},
	},
	lsp_styles = { -- Handles the style of specific lsp hl groups (see `:h lsp-highlight`).
		virtual_text = {
			errors = { "italic" },
			hints = { "italic" },
			warnings = { "italic" },
			information = { "italic" },
			ok = { "italic" },
		},
		underlines = {
			errors = { "underline" },
			hints = { "underline" },
			warnings = { "underline" },
			information = { "underline" },
			ok = { "underline" },
		},
		inlay_hints = {
			background = false,
		},
	},
	custom_highlights = function(colors)
		return {
			WinSeparator = { fg = colors.surface1, style = { "bold" } },

			CursorLineNR = { fg = colors.mauve },
			CursorLine = { bg = colors.base },

			LineNr = { fg = colors.surface2 },

			MiniIndentscopeSymbol = { fg = colors.surface2, style = { "bold" } },

			NonText = { fg = colors.surface0 },
			IblScope = { fg = colors.surface1 },

			GitSignsAddNr = { fg = "#587270" },
			GitSignsChangeNr = { fg = "#66735f" },
			GitSignsDeleteNr = { fg = "#705a75" },

			GitCommitSummary = { fg = colors.green },

			FidgetTask = { fg = colors.surface2 },

			NormalFloat = { bg = colors.mantle, fg = colors.subtext1 },
			FloatBorder = { bg = colors.mantle, fg = base_minus_1, style = { "bold" } },
			FloatTitle = { bg = colors.mantle, fg = colors.green, style = { "bold" } },

			TelescopeNormal = { bg = colors.mantle },
			TelescopeBorder = { bg = colors.mantle, fg = colors.mantle },

			TelescopePrompt = { bg = colors.surface1 },
			TelescopePromptNormal = { bg = colors.surface0 },
			TelescopePromptBorder = { bg = colors.surface0, fg = colors.surface0 },
			TelescopePromptPrefix = { bg = colors.surface0, fg = colors.peach },

			TelescopePromptTitle = { bg = colors.peach, fg = colors.base, style = { "bold" } },
			TelescopeResultsTitle = { bg = colors.mantle, fg = colors.base, style = { "bold" } },
			TelescopePreviewTitle = { bg = colors.green, fg = colors.base, style = { "bold" } },

			TelescopeResults = { bg = colors.mantle },
			TelescopeResultsNormal = { bg = colors.mantle, fg = colors.subtext0 },
			TelescopeSelection = { bg = base_minus_1, fg = colors.lavender },
			TelescopeSelectionCaret = { bg = base_minus_1, fg = colors.lavender },
			TelescopeMatching = { fg = colors.green, style = { "bold", "underline" } },

			NvimTreeNormal = { bg = colors.mantle },
			NvimTreeNormalFloat = { bg = colors.mantle },

			NvimTreeOpenedFile = { fg = colors.yellow, style = { "bold" } },
			NvimTreeOpenedFileIcon = { fg = colors.peach, style = { "bold" } },

			NvimTreeIndentMarker = { fg = colors.surface1, style = { "bold" } },

			NvimTreeCursorLine = { bg = "#262637" },

			NvimTreeRootFolder = { fg = colors.red, style = { "bold" } },
			NvimTreeFolderIcon = { fg = colors.green },
			NvimTreeFolderName = { fg = colors.green },
			NvimTreeEmptyFolderName = { fg = colors.green },
			NvimTreeOpenedFolderName = { fg = colors.green },
			NvimTreeSymlinkFolderName = { fg = colors.green },

			NvimTreeFolderArrowClosed = { fg = colors.surface2, style = { "bold" } },
			NvimTreeFolderArrowOpen = { fg = colors.surface1 },

			CmpNormal = { bg = colors.surface0 },
			CmpBorder = { bg = colors.surface0, fg = colors.surface2, style = { "bold" } },
			CmpBorderTitle = { fg = colors.green, bg = colors.surface0, style = { "bold" } },
			CmpSelect = { bg = colors.surface1 },

			CmpItemAbbr = { fg = colors.subtext1 },
			CmpItemKindKeyword = { fg = colors.subtext1 },
			CmpItemAbbrMatch = { fg = colors.blue },

			CmpDocNormal = { bg = colors.mantle, fg = colors.subtext0 },
			CmpDocBorder = { bg = colors.mantle, fg = base_minus_1, style = { "bold" } },
			CmpDocBorderTitle = { fg = colors.green, bg = colors.mantle, style = { "bold" } },
			CmpDocSelect = { bg = colors.base },

			LspReferenceRead = { bg = colors.surface1 },
			LspReferenceText = { bg = colors.surface1 },
			LspReferenceWrite = { bg = colors.surface1 },

			LspInlayHint = { fg = colors.overlay0 },
			GitBlame = { style = {}, fg = colors.surface2 },

			NotifyBackground = { bg = colors.base },
		}
	end,

	highlight_overrides = {
		all = function(colors)
			return {}
		end,
	},

	integrations = {
		cmp = true,
		gitsigns = true,
		nvimtree = true,
		telescope = {
			enabled = true,
			style = "nvchad",
		},
		treesitter = true,
		-- treesitter_context = true,
		harpoon = true,
		notify = true,
		mini = false,
		fidget = true,
		lualine = {
			normal = {
				a = { bg = C.blue, fg = C.mantle, gui = "bold" },
				b = { bg = "#313244", fg = C.blue },
				c = { bg = "", fg = "#9399b2" },
			},
			insert = {
				a = { bg = C.green, fg = C.base, gui = "bold" },
				b = { bg = "#313244", fg = "#a6e3a1" },
			},
			terminal = {
				a = { bg = C.green, fg = C.base, gui = "bold" },
				b = { bg = "#313244", fg = C.green },
			},
			command = {
				a = { bg = C.peach, fg = C.base, gui = "bold" },
				b = { bg = "#313244", fg = C.peach },
			},
			visual = {
				a = { bg = C.mauve, fg = C.base, gui = "bold" },
				b = { bg = "#313244", fg = C.mauve },
			},
			replace = {
				a = { bg = C.red, fg = C.base, gui = "bold" },
				b = { bg = "#313244", fg = C.red },
			},
			inactive = {
				a = { bg = "", fg = C.blue },
				b = { bg = "", fg = C.surface1, gui = "bold" },
				c = { bg = "", fg = C.overlay0 },
			},
		},
		headlines = true,
		which_key = true,
		noice = true,
		indent_blankline = {
			enabled = true,
			colored_indent_levels = false,
		},
		dap = {
			enabled = true,
			enable_ui = true, -- enable nvim-dap-ui
		},
		barbecue = {
			dim_dirname = true, -- directory name is dimmed by default
			bold_basename = true,
			dim_context = true,
			alt_background = false,
		},
		markdown = {
			false,
		},
		-- For more plugins integrations please scroll down (https://github.com/catppuccin/nvim#integrations)
	},
})

vim.opt.winblend = 0
vim.cmd.colorscheme("catppuccin")

--- Updates a highlight group while preserving its existing highlight definitions.
---
--- @param name string Highlight group name, e.g. "ErrorMsg"
--- @param val vim.api.keyset.highlight Highlight definition map
local function update_hl(name, val)
	local hi = vim.api.nvim_get_hl(0, { name = name })
	for key, value in pairs(val) do
		hi[key] = value
	end
	vim.api.nvim_set_hl(0, name, hi)
end

local transparent_his = {
	"NormalFloat",
	"FloatTitle",
	"FloatBorder",
	"FloatBorder",
	"CmpNormal",
	"CmpBorder",
	"CmpBorderTitle",
	"CmpSelect",
	"CmpDocNormal",
	"CmpDocBorder",
	"CmpDocBorderTitle",
	"CmpDocSelect",
	"TelescopePrompt",
	"NotifyBackground",
}

for _, hi in ipairs(transparent_his) do
	update_hl(hi, { blend = 5 })
end
