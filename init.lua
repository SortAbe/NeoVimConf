vim.cmd("hi clear")
vim.opt.termguicolors = true
vim.cmd("colorscheme cherry_rainbow")
require("meta_colors/map")
require("meta_colors/meta")

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	require("bootloader").lazy(lazypath)
end
vim.opt.rtp:prepend(lazypath)
local opts = require("lazy_opts")
local deprecated_notices = {}
local deprecated_messages = {}

vim.deprecate = function(name, alternative, version, plugin)
	local message = ("Deprecated: %s"):format(name or "unknown")
	if alternative then
		message = ("%s; use %s instead"):format(message, alternative)
	end
	if version then
		message = ("%s; removal version: %s"):format(message, version)
	end
	if plugin then
		message = ("%s; source: %s"):format(message, plugin)
	end
	if deprecated_notices[message] then
		return
	end
	deprecated_notices[message] = true
	table.insert(deprecated_messages, message)
end

vim.api.nvim_create_autocmd("VimLeave", {
	callback = function()
		if #deprecated_messages == 0 then
			return
		end

		io.stderr:write(("\nNeovim deprecated notices (%d):\n"):format(#deprecated_messages))
		for _, message in ipairs(deprecated_messages) do
			io.stderr:write(("  - %s\n"):format(message))
		end
	end
})
require("lazy").setup("plugins", opts)

--Overwritten
vim.opt.expandtab = false
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.softtabstop = 2

vim.o.autoindent = true
vim.o.smartindent = true --when programming a new line autoindents

vim.o.number = true
vim.o.relativenumber = true
vim.o.signcolumn = "number"
vim.o.cursorline = true --error gutter
vim.o.cursorlineopt = "number" --merge with number line

--Undo file
vim.o.undofile = true
vim.opt.undodir = os.getenv("HOME") .. "/.nvim/undodir"

vim.o.ruler = false --Position counter, disabled because custom statusline
vim.o.spr = true

vim.opt.splitright = true
vim.opt.splitbelow = true

vim.o.showcmd = true
vim.o.ignorecase = true
vim.o.smartcase = true --Match case only with upper case
vim.o.pumheight = 8
vim.o.updatetime = 250
vim.o.scrolloff = 2 --Scroll at line from end
vim.o.incsearch = true
vim.o.wrapscan = false

vim.o.virtualedit = "onemore" --Allows cursor to move past the last char in line
vim.opt.mouse = ""

vim.o.wrap = false
vim.o.fillchars = "eob: "
vim.opt.showmode = false
-- vim.o.shortmess = "S" # Noice conflict
vim.opt.shortmess:append("F")
vim.opt.shortmess:append("a")
vim.opt.shortmess:append("W")
vim.opt.shortmess:append("l")

vim.o.listchars = "trail:-,nbsp:+,tab:▏ " --Space hinting
vim.opt.list = true

vim.opt.spell = true
vim.opt.spelllang = "en_us" --Spelling

vim.o.completeopt = "menuone,noinsert" --pop menu even with one option and do not insert
vim.o.foldmethod = "manual"

vim.cmd("set whichwrap+=<,>,[,]")
vim.cmd("set backspace=indent,eol,start")

--Custom
require("mapping")

vim.api.nvim_create_autocmd("CmdlineEnter", {
	callback = function(ev)
		require("commands") --Commands
	end,
})

--Remember folds
local enter = vim.api.nvim_create_augroup("Enter", { clear = true })
vim.api.nvim_create_autocmd(
	{ "BufEnter", "BufWinEnter" },
	{ pattern = "*.*", command = "silent! loadview", group = "Enter" }
)

local leave = vim.api.nvim_create_augroup("Leave", { clear = true })
vim.api.nvim_create_autocmd({ "BufLeave", "BufWinLeave" }, { pattern = "*.*", command = "mkview", group = "Leave" })

--Return cursor shape upon exit
local group = vim.api.nvim_create_augroup("ReturnCursor", { clear = true })
vim.api.nvim_create_autocmd("VimLeave", { command = "set guicursor=a:ver20-blinkon700-blinkoff300", group = group })

-- Python provider
local python3 = vim.fn.exepath("python3")
if python3 ~= "" then
	vim.g.python3_host_prog = python3
end

local diag_show = true
local Hover = vim.api.nvim_create_augroup("Hover", { clear = true })
vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
	pattern = "*",
	callback = function()
		if diag_show then
			vim.diagnostic.show()
			vim.diagnostic.open_float(nil, { focus = false })
		else
			vim.diagnostic.hide()
		end
	end,
	group = "Hover",
})

local Hover = vim.api.nvim_create_augroup("Insert", { clear = true })
vim.api.nvim_create_autocmd({ "InsertEnter" }, {
	pattern = "*",
	callback = function()
		diag_show = false
		vim.diagnostic.hide()
	end,
	group = "Insert",
})
vim.api.nvim_create_autocmd({ "InsertLeave" }, {
	pattern = "*",
	callback = function()
		diag_show = true
		vim.diagnostic.show()
	end,
	group = "Insert",
})

local lsp_capabilities = vim.lsp.protocol.make_client_capabilities()
local has_cmp_lsp, cmp_lsp = pcall(require, "cmp_nvim_lsp")
if has_cmp_lsp then
	lsp_capabilities = cmp_lsp.default_capabilities(lsp_capabilities)
end
vim.lsp.config("*", {
	capabilities = lsp_capabilities,
})

vim.lsp.enable({
	"arduino_language_server",
	"awkls",
	"bashls",
	"clangd",
	"cssls",
	"vtsls",
	"html",
	"phpactor",
	"powershell_es",
	"rust-analyzer",
	"sqls",
	"ty",
})
vim.diagnostic.config({
	virtual_text = false,
	virtual_line = false,
	underline = true,
	update_in_insert = false,
	severity_sort = true,
	float = {
		border = "rounded",
		source = true,
	},
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = "",
			[vim.diagnostic.severity.WARN] = "󰔷",
			[vim.diagnostic.severity.INFO] = "",
			[vim.diagnostic.severity.HINT] = "󰌵",
		},
	},
	numhl = {
		[vim.diagnostic.severity.ERROR] = "ErrorMsg",
		[vim.diagnostic.severity.WARN] = "WarningMsg",
	},
})
if vim.lsp.inlay_hint then
	vim.lsp.inlay_hint.enable(true)
end
require("keymap")
require("clip")
require("filetype")
