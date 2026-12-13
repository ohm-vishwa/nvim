return {
	{
		"j-hui/fidget.nvim",
		event = "LspAttach", -- loads when the first server attaches
		opts = {
			progress = {
				display = {
					done_ttl = 3, -- seconds to keep "done" messages
				},
			},
			notification = {
				window = {
					winblend = 0, -- 0 = solid, 100 = fully transparent
					border = "none",
				},
			},
		},
	},
}
