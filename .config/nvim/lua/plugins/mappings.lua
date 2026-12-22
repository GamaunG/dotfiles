---@module 'lazy'
---@type LazySpec
return {

	{
		"Wansmer/langmapper.nvim", -- https://github.com/Wansmer/langmapper.nvim
		lazy = false,
		priority = 1, -- High priority is needed if you will use `autoremap()`
		config = function()
			require("langmapper").setup {
				custom_desc = function()
					return "which_key_ignore"
				end,
			}
		end,
	},

	{
		"folke/which-key.nvim", -- https://github.com/folke/which-key.nvim
		opts = {
			triggers = {
				{ "<auto>", mode = "nsot" },
			},
		},
	},
}
