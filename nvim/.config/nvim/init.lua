-- Grundeinstellungen
vim.opt.number = true          -- Zeilennummern
vim.opt.relativenumber = false  -- Relative Zeilennummern
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.wrap = false
vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"
vim.opt.termguicolors = true
vim.opt.scrolloff = 8

-- Keybindings
vim.g.mapleader = " "
vim.keymap.set("n", "<leader>w", ":w<CR>")   -- Speichern
vim.keymap.set("n", "<leader>q", ":q<CR>")   -- Beenden
vim.keymap.set("n", "<C-h>", "<C-w>h")       -- Fenster navigation
vim.keymap.set("n", "<C-l>", "<C-w>l")
vim.keymap.set("n", "<C-j>", "<C-w>j")
vim.keymap.set("n", "<C-k>", "<C-w>k")


-- lazy.nvim bootstrap
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git", "clone", "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable", lazypath
    })
end
vim.opt.rtp:prepend(lazypath)

-- Plugins
require("lazy").setup("plugins")
