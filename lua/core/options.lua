vim.cmd("hi clear")
vim.opt.termguicolors = true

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
