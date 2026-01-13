require("cord").setup({
	editor = {
		tooltip = "I use Neovim (btw)",
	},
	display = {
		theme = "catppuccin",
		flavor = "accent",
		swap_fields = true,
	},
	buttons = {
		{
			label = "View Repository",
			url = function(opts)
				return opts.repo_url
			end,
		},
	},
	idle = {
		timeout = 90 * 1000,
		show_status = false,
	},
  plugins = {
    ['cord.plugins.visibility'] = {
      precedence = 'blacklist',
      rules = {
        blacklist = {
          { type = 'glob', value = '**/projects/work/**' },
        },
      },
    },
  },
})
