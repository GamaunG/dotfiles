local configs = require "nvchad.configs.lspconfig"

-- https://cmp.saghen.dev/installation.html#merging-lsp-capabilities
configs.capabilities = require('blink.cmp').get_lsp_capabilities(configs.capabilities)


if not vim.lsp.util._get_line_byte_from_position and vim.pos and vim.pos.lsp then
	---@diagnostic disable-next-line: duplicate-set-field
	vim.lsp.util._get_line_byte_from_position = function(bufnr, position, offset_encoding)
		return vim.pos.lsp(bufnr, position, offset_encoding or "utf-16").col
	end
end

local servers = {
	html = {},
	jsonls = {},
	yamlls = {},
	bashls = {},
	texlab = {}, -- LaTeX
	cssls = {
		settings = {
			css = {
				validate = false,
				lint = {
					unknownAtRules = "ignore",
				}
			},
			scss = {
				validate = true,
				lint = {
					unknownAtRules = "ignore",
				}
			},
			less = {
				validate = true,
				lint = {
					unknownAtRules = "ignore",
				}
			},
		},
	},
	clangd = {},
	gopls = {},
	djlsp = {},				-- django (Python)
	ty = {},				-- Python
	ruff = {                -- Python
		init_options = {
			settings = {
				lint = {
					enable = true,
					extendSelect = { "ANN", "W" },
					ignore = { "E741", "E402" },
				},
			},
		},
	},
	qmlls = {
		cmd = { 'qmlls6' },
	},
	lua_ls = { -- copied from $XDG_DATA_HOME/nvim/lazy/NvChad/lua/nvchad/configs/lspconfig.lua
		settings = {
			Lua = {
				diagnostics = {
					globals = { "vim" },
				},
				workspace = {
					library = {
						vim.fn.expand "$VIMRUNTIME/lua",
						vim.fn.expand "$VIMRUNTIME/lua/vim/lsp",
						vim.fn.stdpath "data" .. "/lazy/ui/nvchad_types",
						vim.fn.stdpath "data" .. "/lazy/lazy.nvim/lua/lazy",
						"${3rd}/luv/library",
					},
					maxPreload = 100000,
					preloadFileSize = 10000,
				},
			},
		},
	},
}

-- Rounded border style
local orig_util_open_floating_preview = vim.lsp.util.open_floating_preview
---@diagnostic disable-next-line: duplicate-set-field
function vim.lsp.util.open_floating_preview(contents, syntax, opts, ...)
	opts = opts or {}
	opts.border = "rounded"
	return orig_util_open_floating_preview(contents, syntax, opts, ...)
end

-- Remaps
local function on_attach(_, bufnr)
	local function opts(desc)
		return { buffer = bufnr, desc = "LSP " .. desc }
	end

	local map = vim.keymap.set
	map("n", "gr", function() require("telescope.builtin").lsp_references { include_current_line = true } end, opts "References")
	map("n", "gd", function() require("telescope.builtin").lsp_definitions {} end, opts "Go to definition")
	map("n", "gi", function() require("telescope.builtin").lsp_implementations {} end, opts "Go to implementation")
	map("n", "gD", vim.lsp.buf.declaration, opts "Go to declaration")
	map("n", "<leader>D", function() require("telescope.builtin").lsp_type_definitions {} end, opts "Go to type definition")
	map("n", "<leader>lf", vim.diagnostic.open_float, opts "Floating diagnostics")
	map("n", "<leader>ls", vim.lsp.buf.signature_help, opts "Show signature help")
	map("n", "<leader>wa", vim.lsp.buf.add_workspace_folder, opts "Add workspace folder")
	map("n", "<leader>wr", vim.lsp.buf.remove_workspace_folder, opts "Remove workspace folder")
	map("n", "<leader>wl", function() print(vim.inspect(vim.lsp.buf.list_workspace_folders())) end, opts "List workspace folders")
	map("n", "<leader>rn", require "nvchad.lsp.renamer", opts "NvRenamer")
	map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts "Code action")
end

vim.lsp.config("*", {
	on_init = configs.on_init,
	on_attach = on_attach,
	capabilities = configs.capabilities,
})

-- prevents custom mappings from being overridden by server-specific on_attach functions (like clangd)
vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local bufnr = args.buf
		on_attach(nil, bufnr)
	end,
})

require("nvchad.configs.lspconfig").defaults()

for name, opts in pairs(servers) do
	vim.lsp.config(name, opts)
	vim.lsp.enable(name)
end

vim.api.nvim_create_user_command("LspInfo", "checkhealth vim.lsp", {})
