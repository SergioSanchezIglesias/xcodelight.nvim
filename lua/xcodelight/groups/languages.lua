local M = {}

local hl = vim.api.nvim_set_hl

function M.setup(colors)
	-- Xcode's colour roles: system symbols in purple, project symbols in green,
	-- declarations in blue and local variables in the text colour.
	local x = {
		plain = { fg = colors.fg },
		keyword = { fg = colors.keyword, bold = true },
		project = { fg = "#02695C" }, -- own functions, properties and globals
		project_type = { fg = "#03856F" }, -- own types
		system = { fg = "#8B0198" }, -- system functions and properties
		system_type = { fg = "#9D30CF" }, -- system types
		declaration = { fg = "#00617A" }, -- where a function or field is declared
		type_declaration = { fg = "#027E9E" }, -- where a type is declared
		macro = { fg = "#78492A" }, -- macros
	}

	local treesitter = {
		["function"] = x.project,
		["function.call"] = x.project,
		["function.method"] = x.project,
		["function.method.call"] = x.project,
		["function.builtin"] = x.system,
		["function.macro"] = x.macro,
		["type"] = x.system_type,
		["type.builtin"] = x.system_type,
		["type.definition"] = x.type_declaration,
		["module"] = x.plain,
		["variable"] = x.plain,
		["variable.parameter"] = x.plain,
		["variable.member"] = x.project,
		["property"] = x.project,
		["constant"] = x.project,
		["constant.macro"] = x.macro,
	}

	local lsp_type = {
		["function"] = x.project,
		method = x.project,
		property = x.project,
		enumMember = x.project,
		macro = x.macro,
		type = x.project_type,
		class = x.project_type,
		struct = x.project_type,
		enum = x.project_type,
		interface = x.project_type,
		parameter = x.plain,
		variable = x.plain,
	}

	-- Type and modifier combinations sent by the language server.
	local lsp_typemod = {
		["variable.globalScope"] = x.project,
		["variable.fileScope"] = x.project,
	}
	for _, kind in ipairs({ "function", "method", "property", "enumMember" }) do
		lsp_typemod[kind .. ".defaultLibrary"] = x.system
		lsp_typemod[kind .. ".declaration"] = x.declaration
	end
	for _, kind in ipairs({ "type", "class", "struct", "enum", "interface" }) do
		lsp_typemod[kind .. ".defaultLibrary"] = x.system_type
		lsp_typemod[kind .. ".declaration"] = x.type_declaration
	end

	-- Otherwise "static" or "readonly" alone would hide the colours above.
	for _, mod in ipairs({ "readonly", "static", "defaultLibrary" }) do
		hl(0, "@lsp.mod." .. mod, {})
	end

	-- "" is the general value; the rest are languages with their own groups.
	for _, lang in ipairs({ "", ".c", ".cpp", ".swift", ".python", ".javascript", ".typescript", ".go", ".lua" }) do
		for group, style in pairs(treesitter) do
			hl(0, "@" .. group .. lang, style)
		end
		for kind, style in pairs(lsp_type) do
			hl(0, "@lsp.type." .. kind .. lang, style)
		end
		for combo, style in pairs(lsp_typemod) do
			hl(0, "@lsp.typemod." .. combo .. lang, style)
		end
	end

	-- C and C++: the same colours as Swift. clangd does not mark library headers as
	-- system code, so types, macros and constants always use the system colours.
	local c = {
		func = x.project, -- function calls
		func_decl = x.declaration, -- function definitions
		type = x.system_type, -- types
		field = x.project, -- struct fields
		param = x.plain, -- parameters
		macro = x.system, -- macros, constants and enums
		directive = x.macro, -- #include, #define: brown as in Xcode
		number = { fg = colors.number }, -- numbers
		escape = { fg = colors.string }, -- \n inside strings
	}
	local c_groups = {
		["@function"] = c.func_decl,
		["@function.call"] = c.func,
		["@function.method"] = c.func_decl,
		["@function.method.call"] = c.func,
		["@function.macro"] = c.macro,
		["@type"] = c.type,
		["@type.builtin"] = x.keyword, -- int, char... as in Xcode
		["@type.definition"] = c.type,
		["@variable.parameter"] = c.param,
		["@variable.member"] = c.field,
		["@property"] = c.field,
		["@constant"] = c.macro,
		["@constant.builtin"] = c.macro,
		["@constant.macro"] = c.macro,
		["@number"] = c.number,
		["@number.float"] = c.number,
		["@string.escape"] = c.escape,
		["@keyword.import"] = c.directive,
		["@keyword.directive"] = c.directive,
		["@keyword.directive.define"] = c.directive,
		["@lsp.type.macro"] = c.macro,
		["@lsp.type.parameter"] = c.param,
		["@lsp.type.function"] = c.func,
		["@lsp.type.method"] = c.func,
		["@lsp.typemod.function.declaration"] = c.func_decl,
		["@lsp.typemod.method.declaration"] = c.func_decl,
		["@lsp.type.property"] = c.field,
		["@lsp.typemod.property.declaration"] = c.field,
		["@lsp.type.enumMember"] = c.macro,
		["@lsp.typemod.enumMember.declaration"] = c.macro,
		["@lsp.typemod.enumMember.defaultLibrary"] = c.macro,
	}
	for _, kind in ipairs({ "type", "class", "enum" }) do
		c_groups["@lsp.type." .. kind] = c.type
		c_groups["@lsp.typemod." .. kind .. ".declaration"] = c.type
		c_groups["@lsp.typemod." .. kind .. ".defaultLibrary"] = c.type
	end
	for _, lang in ipairs({ ".c", ".cpp" }) do
		for group, style in pairs(c_groups) do
			hl(0, group .. lang, style)
		end
	end

	-- Swift: used until sourcekit-lsp answers and tells own symbols (green) from
	-- system ones (purple). The .declaration, .label and .type captures come from
	-- after/queries/swift/highlights.scm
	local swift = {
		["constant.builtin"] = x.keyword, -- nil
		["function.method"] = x.declaration, -- func name()
		["function.call.type"] = x.system_type, -- Text(), Button()
		["function.method.call"] = x.system, -- .disabled(), .insert()
		["variable.member"] = x.system, -- .isEmpty, .red
		["variable.member.declaration"] = x.declaration, -- var name
		["variable.member.label"] = x.system_type, -- text:, value:
		["variable.parameter"] = x.declaration,
		["type.declaration"] = x.type_declaration, -- struct ContentView
	}
	for group, style in pairs(swift) do
		hl(0, "@" .. group .. ".swift", style)
	end
	-- sourcekit-lsp reports @State, @Query and similar attributes as macros
	hl(0, "@lsp.type.macro.swift", x.system)
end

return M
