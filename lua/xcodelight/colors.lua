local colors = {
	-- Base colors
	bg = "#FFFFFF", -- Background
	bg_alt = "#F4F5F7", -- Sidebar and secondary backgrounds
	bg_dark = "#ECEEF1", -- Darker variant (prompts, panels)
	bg_light = "#F7F8FA", -- Popups and floating windows
	bg_highlight = "#E8F2FF", -- Line highlight background

	fg = "#322629", -- Primary text (variables, identifiers)
	fg_alt = "#3D3D3D", -- Secondary text
	fg_dark = "#5F6670", -- Tertiary text
	fg_darker = "#5D6C79", -- Comments and dimmed text

	-- Syntax colors (sampled from Xcode's light theme)
	keyword = "#C4246E", -- Keywords (var, let, if, class, func)
	string = "#CA2C1D", -- String literals
	comment = "#6A7085", -- Comments
	number = "#0067A0", -- Numbers and numeric literals
	boolean = "#C4246E", -- Booleans (true, false)
	function_name = "#02695C", -- Function names and calls
	variable = "#322629", -- Variables and identifiers
	constant = "#02695C", -- Constants
	type = "#9D30CF", -- Types and classes
	property = "#02695C", -- Object properties
	parameter = "#322629", -- Function parameters

	-- Additional purple for specific contexts
	purple = "#9D30CF", -- Xcode-style lighter purple for parameters/argument types

	-- Language-specific elements
	preprocessor = "#C4246E", -- Preprocessor directives, imports
	attribute = "#8B0198", -- Attributes and decorators
	operator = "#322629", -- Operators (+, -, =, etc.)
	punctuation = "#322629", -- Punctuation marks

	-- Swift/Objective-C specific
	swift_attribute = "#8B0198", -- @objc, @available, etc.
	objc_directive = "#C4246E", -- #pragma, #import

	-- UI elements
	cursor = "#E5383D", -- Cursor
	cursor_visual = "#0F68A0", -- Cursor in visual mode
	cursor_line = "#F4F4F4", -- Current line highlight
	selection = "#F3CDEB", -- Selected item in lists
	visual = "#A4CDFF", -- Visual selection background
	visualmode_highlight_bg = "#A4CDFF", -- Visual mode text selection background
	search = "#FFE58F", -- Search match background
	search_fg = "#6B4300", -- Search match text

	-- Gutter and line numbers
	line_number = "#8A8F98", -- Line numbers
	indent_guide = "#C9CCD3", -- Indentation guides
	indent_guide_active = "#9AA0AA", -- Guide of the current scope
	gutter_bg = "#FFFFFF", -- Gutter background

	-- Borders and UI chrome
	border = "#C3C8CF", -- Window borders and separators
	separator = "#D9DCE1", -- Split window separators

	-- Status bar and tabs
	status_bg = "#ECEEF1", -- Status line background
	status_fg = "#3D3D3D", -- Status line text
	tab_active_bg = "#FFFFFF", -- Active tab background
	tab_active_fg = "#322629", -- Active tab text
	tab_inactive_bg = "#ECEEF1", -- Inactive tab background
	tab_inactive_fg = "#5F6670", -- Inactive tab text

	-- Diagnostic colors (matching Xcode 16 issue navigator)
	error = "#C4161C", -- Error messages
	warning = "#8A6100", -- Warning messages
	info = "#0B62D6", -- Info messages
	hint = "#0F68A0", -- Hint messages

	-- Git version control colors
	git_add = "#23753A", -- Added/new lines
	git_change = "#8A6100", -- Modified lines
	git_delete = "#C4161C", -- Deleted lines
	git_ignored = "#5D6C79", -- Ignored files

	-- Diff colors
	diff_add = "#DDF4E0", -- Diff addition background
	diff_add_fg = "#1D6331", -- Diff addition text
	diff_delete = "#FBE1DF", -- Diff deletion background
	diff_delete_fg = "#A81217", -- Diff deletion text
	diff_change = "#FAF0CF", -- Diff change background
	diff_change_fg = "#735000", -- Diff change text

	-- Special comment types
	todo = "#8A6100", -- TODO comments
	fixme = "#C4161C", -- FIXME comments
	note = "#0B62D6", -- NOTE comments

	-- Completion and popup menus (enhanced for better visibility)
	pmenu_bg = "#EEEBF8", -- Popup menu background
	pmenu_fg = "#3D3D3D", -- Popup menu text
	pmenu_sel_bg = "#C4246E", -- Selected popup item background
	pmenu_sel_fg = "#FFFFFF", -- Selected popup item text
	pmenu_scrollbar = "#D9DCE1", -- Popup menu scrollbar

	-- Additional UI elements
	scrollbar_thumb = "#A9AFB8", -- Scrollbar thumb

	-- Code folding
	fold_bg = "#ECEEF1", -- Folded code background
	fold_fg = "#5F6670", -- Folded code text

	-- Matching elements
	match_paren = "#0B62D6", -- Matching parentheses/brackets

	-- Search incremental
	inc_search = "#FFC66D", -- Incremental search background

	-- Spell checking
	spell_bad = "#C4161C", -- Misspelled words
	spell_cap = "#8A6100", -- Capitalization errors
	spell_rare = "#0B62D6", -- Rare words
	spell_local = "#326D74", -- Regional spelling

	-- Debug and breakpoints
	debug_breakpoint = "#C4161C", -- Breakpoint indicator
	debug_current_line = "#D5F0C8", -- Current debug line

	-- Terminal colors (matching Xcode's integrated terminal)
	terminal_black = "#262626",
	terminal_red = "#C4161C",
	terminal_green = "#23753A",
	terminal_yellow = "#8A6100",
	terminal_blue = "#0B4F79",
	terminal_magenta = "#9B2393",
	terminal_cyan = "#0F68A0",
	terminal_white = "#8A929C",

	-- Bright terminal colors
	terminal_bright_black = "#5D6C79",
	terminal_bright_red = "#D92B31",
	terminal_bright_green = "#326D74",
	terminal_bright_yellow = "#815F03",
	terminal_bright_blue = "#0B62D6",
	terminal_bright_magenta = "#6C36A9",
	terminal_bright_cyan = "#1A7F9C",
	terminal_bright_white = "#A9AFB8",
}

return colors
