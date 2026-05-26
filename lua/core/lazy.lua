local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	require("logic/bootloader").lazy(lazypath)
end
vim.opt.rtp:prepend(lazypath)
local opts = require("core/lazy_opts")
require("lazy").setup("plugins", opts)
