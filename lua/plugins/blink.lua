return {
	{
		'saghen/blink.cmp',
		version = '1.*',
		opts = {
			keymap = {
				preset = 'none',

				['<Down>'] = { 'select_next', 'fallback' },
				['<Up>'] = { 'select_prev', 'fallback' },
				['<CR>'] = { 'accept', 'fallback' },             -- accepts only a selected item
				['<Tab>'] = { 'accept', 'snippet_forward', 'fallback' }, -- accept, or jump to next snippet field
				['<S-Tab>'] = { 'snippet_backward', 'fallback' },
				['<Esc>'] = { 'hide', 'fallback' },              -- first Esc closes the menu, like VS Code

				-- Ctrl+Space: open the menu, press again to toggle documentation
				['<C-space>'] = { 'show', 'show_documentation', 'hide_documentation' },
				['<C-e>'] = { 'hide', 'fallback' },

				-- scroll the documentation popup
				['<C-b>'] = { 'scroll_documentation_up', 'fallback' },
				['<C-f>'] = { 'scroll_documentation_down', 'fallback' },

				-- Ctrl+Shift+Space: parameter hints (signature help)
				['<C-S-space>'] = { 'show_signature', 'hide_signature', 'fallback' },
			},

			completion = {
				list = {
					selection = { preselect = false, auto_insert = false },
				},

				-- documentation popup beside the menu, shown automatically
				documentation = {
					auto_show = true,
					auto_show_delay_ms = 200,
					window = { border = 'rounded' },
				},

				-- grey preview text inline, like VS Code's inline suggestion
				ghost_text = { enabled = true },

				-- adds () after you accept a function
				accept = { auto_brackets = { enabled = true } },

				menu = {
					border = 'rounded',
					draw = {
						-- icon | name + type hint | kind, like VS Code's list
						columns = {
							{ 'kind_icon' },
							{ 'label',    'label_description', gap = 1 },
							{ 'kind' },
						},
					},
				},
			},

			signature = {
				enabled = true, -- parameter hints while typing arguments
				window = { border = 'rounded' },
			},
			sources = {
				default = { 'lsp', 'path', 'snippets', 'buffer', 'todo' },
				per_filetype = {
					lua = { inherit_defaults = true, 'lazydev' },
				},
				providers = {
					lazydev = {
						name = 'LazyDev',
						module = 'lazydev.integrations.blink',
						score_offset = 100,
					},
					todo = {
						name = 'Todo',
						module = 'config.todo_source',
						score_offset = 200, -- show above everything else
					},
				},
			},

			fuzzy = { implementation = 'lua' },
		},
	},
}
