return {
	{
		'saghen/blink.cmp',
		version = '1.*', -- v2 needs blink.lib, so stay on v1
		dependencies = {
			{
				'L3MON4D3/LuaSnip',
				version = '2.*',
				build = (function()
					-- regex support in snippets; skipped where make is missing
					if vim.fn.has 'win32' == 1 or vim.fn.executable 'make' == 0 then
						return
					end
					return 'make install_jsregexp'
				end)(),
				dependencies = { 'rafamadriz/friendly-snippets' },
				config = function()
					require('luasnip.loaders.from_vscode').lazy_load()
				end,
			},
		},
		opts = {
			keymap = {
				preset = 'none',

				-- navigate with arrows, nothing is preselected
				['<Down>'] = { 'select_next', 'fallback' },
				['<Up>'] = { 'select_prev', 'fallback' },

				-- Enter / Tab accept only an item you selected
				['<CR>'] = { 'accept', 'fallback' },
				['<Tab>'] = { 'accept', 'snippet_forward', 'fallback' },
				['<S-Tab>'] = { 'snippet_backward', 'fallback' },

				-- your old LuaSnip jump keys
				['<C-l>'] = { 'snippet_forward', 'fallback' },
				['<C-h>'] = { 'snippet_backward', 'fallback' },

				-- VS Code style
				['<C-space>'] = { 'show', 'show_documentation', 'hide_documentation' },
				['<Esc>'] = { 'hide', 'fallback' },
				['<C-e>'] = { 'hide', 'fallback' },
				['<C-b>'] = { 'scroll_documentation_up', 'fallback' },
				['<C-f>'] = { 'scroll_documentation_down', 'fallback' },
				['<C-S-space>'] = { 'show_signature', 'hide_signature', 'fallback' },
			},

			appearance = {
				nerd_font_variant = 'mono',
				kind_icons = {
					Text = '󰉿',
					Method = '󰆧',
					Function = '󰊕',
					Constructor = '',
					Field = '',
					Variable = '󰆧',
					Class = '󰌗',
					Interface = '',
					Module = '',
					Property = '',
					Unit = '',
					Value = '󰎠',
					Enum = '',
					Keyword = '󰌋',
					Snippet = '',
					Color = '󰏘',
					File = '󰈙',
					Reference = '',
					Folder = '󰉋',
					EnumMember = '',
					Constant = '󰇽',
					Struct = '',
					Event = '',
					Operator = '󰆕',
					TypeParameter = '󰊄',
				},
			},

			completion = {
				list = { selection = { preselect = false, auto_insert = false } },
				accept = { auto_brackets = { enabled = true } }, -- adds () after functions
				ghost_text = { enabled = true },         -- grey inline preview
				documentation = {
					auto_show = true,
					auto_show_delay_ms = 200,
					window = { border = 'rounded' },
				},
				menu = {
					border = 'rounded',
					draw = {
						-- icon | label + detail | source, like your old [LSP] / [Buffer] tags
						columns = {
							{ 'kind_icon' },
							{ 'label',      'label_description', gap = 1 },
							{ 'source_name' },
						},
					},
				},
			},

			signature = { enabled = true, window = { border = 'rounded' } },

			snippets = { preset = 'luasnip' },

			sources = {
				default = { 'lsp', 'path', 'snippets', 'buffer' },
				per_filetype = {
					lua = { inherit_defaults = true, 'lazydev' },
				},
				providers = {
					lazydev = {
						name = 'LazyDev',
						module = 'lazydev.integrations.blink',
						score_offset = 100, -- lazydev items first, like your group_index = 0
					},
				},
			},

			fuzzy = { implementation = 'lua' }, -- no Rust binary needed
		},
	},
}
