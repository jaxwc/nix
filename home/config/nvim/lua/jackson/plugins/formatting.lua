return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	cmd = { "ConformInfo" },
	keys = {
		{
			"<leader>fm",
			function()
				require("conform").format({ async = true, lsp_fallback = true })
			end,
			desc = "Format buffer",
		},
	},
	opts = {
		formatters_by_ft = {
			java = { "google-java-format" },
			lua = { "stylua" },
			python = { "ruff_organize_imports", "ruff_format" },
			javascript = { "prettier" },
			typescript = { "prettier" },
			javascriptreact = { "prettier" },
			typescriptreact = { "prettier" },
			json = { "prettier" },
			html = { "prettier" },
			css = { "prettier" },
			markdown = { "prettier" },
			sh = { "shfmt" },
			bash = { "shfmt" },
			c = { "clang-format" },
			cpp = { "clang-format" },
			nix = { "alejandra" },
			sql = { "sql_formatter" },
			mysql = { "sql_formatter" },
		},
		formatters = {
			sql_formatter = {
				prepend_args = {
					"-c",
					vim.json.encode({
						language = "mysql",
						keywordCase = "upper",
						expressionWidth = 80,
					}),
				},
			},
		},
		format_on_save = {
			timeout_ms = 3000,
			lsp_fallback = true,
		},
	},
}
