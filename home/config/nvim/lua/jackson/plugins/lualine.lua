return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		local mode = {
			"mode",
			fmt = function(str)
				return " " .. str
			end,
		}

		local diff = {
			"diff",
			colored = true,
			symbols = { added = " ", modified = " ", removed = " " },
		}

		local branch = {
			"branch",
			icon = "",
		}

		local filename = {
			"filename",
			file_status = true,
			path = 0,
		}

		-- tokyonight's lualine theme, with normal mode on the nix theme's accent instead of blue
		local theme_path = vim.fs.dirname(vim.fn.stdpath("config")) .. "/nix-theme/nvim.json"
		local accent = vim.json.decode(table.concat(vim.fn.readfile(theme_path), "\n")).colors.accent
		local theme = require("lualine.themes.tokyonight-storm")
		theme.normal.a.bg = accent
		theme.normal.b.fg = accent

		require("lualine").setup({
			options = {
				theme = theme,
				component_separators = { left = "", right = "" },
				section_separators = { left = "|", right = "" },
				globalstatus = true,
			},
			sections = {
				lualine_a = { mode },
				lualine_b = { branch },
				lualine_c = { diff, filename },
				lualine_x = {
					{ "filetype" },
				},
			},
		})
	end,
}
