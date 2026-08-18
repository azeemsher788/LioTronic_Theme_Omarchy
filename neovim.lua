return {
	{
		"loctvl842/monokai-pro.nvim",
		lazy = true,
		priority = 1000,
		config = function()
			require("monokai-pro").setup({
				transparent_background = true,
				background_clear = {
					"nvim-tree", -- for NvimTree
					"neo-tree", -- for Neo-tree
					"bufferline", -- optional
					"telescope", -- optional
					"which-key", -- optional
					"notify", -- optional
				},
				filter = "classic", -- subtheme like "pro", "spectrum", etc.
				styles = {
					comment = { italic = true },
					keyword = { italic = true },
				},
				--       overridePalette = function(filter)
				--       return {
				--         --accent4: #9ece6a"" /* for strings */
				--         accent4 = "#79ff1f",
				--         accent5 =  "#0db9d7"
				--
				--       }
				--       end,
				override = function(c)
					-- Customize Neo-tree directory color

					--       -- `c` is the colorscheme object passed into override
					return {
						NeoTreeDirectoryIcon = { fg = "#45e6ee" }, -- Corrected syntax
						-- Strings (e.g. "Hello")
						["@string"] = { fg = "#A2E89C" },
						["String"] = { fg = "#A2E89C" },
						["@boolean"] = { fg = c.base.yellow }, -- ← Light yellow/orange
						["Boolean"] = { fg = c.base.yellow }, -- ← For non-TS highlight
						["@number"] = { fg = c.base.yellow }, -- ← For non-TS highlight
						["Number"] = { fg = c.base.yellow }, -- ← For non-TS highlight
						--     ["@function"] = { fg = "#A6E22E" },
						--     ["@function.method"] = { fg = "#A6E22E" },
						--     ["Function"] = { fg = "#A6E22E" },
						--
						--     -- Class names
						["@type"] = { fg = "#A6E22E" },
						["@constructor"] = { fg = "#A6E22E" },
						["@class"] = { fg = "#A6E22E" },

						-- Keywords: `def`, `class`
						--     ["@keyword.function"] = { fg = "#66D9EF" },
						--     ["@function.call"] = { fg = "#66D9EF" },
						--     ["@function.call.python"] = { fg = "#66D9EF" },
						--     ["@keyword"] = { fg = "#66D9EF" },
						--     ["@keyword.type.python"] = { fg = "#66D9EF" },
						--     ["@keyword.type"] = { fg = "#66D9EF" },
						--     ["Keyword"] = { fg = "#66D9EF" },
						--     ["@keyword.class"] = { fg = "#66D9EF" },  -- ← 🔥 specific for `class`
						-- [      "@function.call.python"] = { fg = "#66D9EF", italic = true },

						--
						--     ["@parameter"] = { fg = "#F5F858" },
						--     ["@variable.parameter"] = { fg = "#F5F858" }, -- Sometimes used by TS parsers
						-- --     ["@variable"] = { fg = "#F5F858" },
					}
				end,
			})
			-- vim.cmd("colorscheme monokai-pro")
		end,
	},
	{
		"LazyVim/LazyVim",
		opts = {
			colorscheme = "monokai-pro",
		},
	},
}
