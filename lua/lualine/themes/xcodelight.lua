-- lualine theme. Loaded by lualine when its theme is "auto" or "xcodelight".
local options = require("xcodelight").options
local colors = vim.tbl_extend("force", require("xcodelight.colors"), options.color_overrides or {})

local section_bg = "#D5D8DE"
local bar_bg = options.transparent and "NONE" or colors.status_bg

local function mode(color)
	return {
		a = { fg = "#FFFFFF", bg = color, gui = "bold" },
		b = { fg = colors.fg, bg = section_bg },
		c = { fg = colors.fg, bg = bar_bg },
	}
end

return {
	normal = mode(colors.keyword), -- pink
	insert = mode(colors.function_name), -- green
	visual = mode(colors.type), -- purple
	replace = mode(colors.string), -- red
	command = mode("#00617A"), -- blue
	terminal = mode(colors.function_name),
	inactive = {
		a = { fg = colors.fg_dark, bg = section_bg },
		b = { fg = colors.fg_dark, bg = bar_bg },
		c = { fg = colors.fg_dark, bg = bar_bg },
	},
}
