vim.api.nvim_set_hl(0, "TabLineFill", { link = "TabLine" })
vim.api.nvim_set_hl(0, "Terminal", { link = "Normal" })
vim.api.nvim_set_hl(0, "CursorColumn", { link = "CursorLine" })
vim.api.nvim_set_hl(0, "CursorIM", { link = "Cursor" })
vim.api.nvim_set_hl(0, "LineNrAbove", { link = "LineNr" })
vim.api.nvim_set_hl(0, "LineNrBelow", { link = "LineNr" })
vim.api.nvim_set_hl(0, "Debug", { link = "Special" })
vim.api.nvim_set_hl(0, "diffAdded", { link = "String" })
vim.api.nvim_set_hl(0, "diffRemoved", { link = "WarningMsg" })
vim.api.nvim_set_hl(0, "diffOnly", { link = "WarningMsg" })
vim.api.nvim_set_hl(0, "diffNoEOL", { link = "WarningMsg" })
vim.api.nvim_set_hl(0, "diffIsA", { link = "WarningMsg" })
vim.api.nvim_set_hl(0, "diffIdentical", { link = "WarningMsg" })
vim.api.nvim_set_hl(0, "diffDiffer", { link = "WarningMsg" })
vim.api.nvim_set_hl(0, "diffCommon", { link = "WarningMsg" })
vim.api.nvim_set_hl(0, "diffBDiffer", { link = "WarningMsg" })
vim.api.nvim_set_hl(0, "lCursor", { link = "Cursor" })
vim.api.nvim_set_hl(0, "CurSearch", { link = "Search" })
vim.api.nvim_set_hl(0, "CursorLineFold", { link = "CursorLine" })
vim.api.nvim_set_hl(0, "CursorLineSign", { link = "CursorLine" })
vim.api.nvim_set_hl(0, "Character", { link = "Constant" })
vim.api.nvim_set_hl(0, "Conditional", { link = "Statement" })
vim.api.nvim_set_hl(0, "Define", { link = "PreProc" })
vim.api.nvim_set_hl(0, "Exception", { link = "Statement" })
vim.api.nvim_set_hl(0, "Include", { link = "PreProc" })
vim.api.nvim_set_hl(0, "Label", { link = "Statement" })
vim.api.nvim_set_hl(0, "Operator", { link = "Statement" })
vim.api.nvim_set_hl(0, "PreCondit", { link = "PreProc" })
vim.api.nvim_set_hl(0, "Repeat", { link = "Statement" })
vim.api.nvim_set_hl(0, "SpecialChar", { link = "Special" })
vim.api.nvim_set_hl(0, "MessageWindow", { link = "Pmenu" })
vim.api.nvim_set_hl(0, "PopupNotification", { link = "Todo" })
vim.api.nvim_set_hl(0, "Structure", { link = "Typedef" })
vim.api.nvim_set_hl(0, "Float", { link = "Number" })

-- Tree map

--Java
vim.api.nvim_set_hl(0, "@type.builtin.java", { link = "Type" })
vim.api.nvim_set_hl(0, "@punctuation.bracket.java", { link = "Delimiter" })
vim.api.nvim_set_hl(0, "@variable.java", { link = "Variable" })
vim.api.nvim_set_hl(0, "@keyword.import.java", { link = "Keyword" })

--SQL
vim.api.nvim_set_hl(0, "@variable.sql", { link = "Variable" })
vim.api.nvim_set_hl(0, "@field.sql", { link = "StorageClass" })

--HTML
vim.api.nvim_set_hl(0, "@tag.html", { link = "Tag" })
vim.api.nvim_set_hl(0, "@tag.delimiter.html", { link = "Delimiter" })
vim.api.nvim_set_hl(0, "@tag.attribute.html", { link = "StorageClass" })
vim.api.nvim_set_hl(0, "@operator.html", { link = "Delimiter" })

--CSS
vim.api.nvim_set_hl(0, "@property.css", { link = "StorageClass" })

--JavaScript
vim.api.nvim_set_hl(0, "@type.builtin.javascript", { link = "Type" })
vim.api.nvim_set_hl(0, "@constructor.javascript", { link = "Type" })
vim.api.nvim_set_hl(0, "@property.javascript", { link = "StorageClass" })
vim.api.nvim_set_hl(0, "@variable.member.javascript", { link = "Identifier" })
vim.api.nvim_set_hl(0, "@variable.javascript", { link = "Variable" })
vim.api.nvim_set_hl(0, "@keyword.javascript", { link = "Special" })
vim.api.nvim_set_hl(0, "@variable.builtin.javascript", { link = "Keyword" })

--Python
vim.api.nvim_set_hl(0, "@string.python", { link = "@spell" })
vim.api.nvim_set_hl(0, "@string.python", { link = "String" })
vim.api.nvim_set_hl(0, "@constructor.python", { link = "Type" })
vim.api.nvim_set_hl(0, "@string.regexp.python", { link = "SpecialComment" })
vim.api.nvim_set_hl(0, "@variable.python", { link = "Variable" })
vim.api.nvim_set_hl(0, "@keyword.directive.python", { link = "PreProc" })
vim.api.nvim_set_hl(0, "@keyword.import.python", { link = "PreProc" })
vim.api.nvim_set_hl(0, "@variable.parameter.python", { link = "Parameter" })
vim.api.nvim_set_hl(0, "@boolean.python", { link = "Boolean" })

--Rust
vim.api.nvim_set_hl(0, "@function.macro.rust", { link = "Macro" })
vim.api.nvim_set_hl(0, "@keyword.rust", { link = "Keyword" })

--Text
vim.api.nvim_set_hl(0, "@text.note", { link = "Todo" })
