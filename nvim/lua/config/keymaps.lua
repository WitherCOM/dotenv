-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local function close_on_select(func)
  return function(...)
    func(...)
    vim.cmd("close") -- Closes the floating window
  end
end

vim.keymap.set("n", "gd", close_on_select(vim.lsp.buf.definition), { noremap = true, silent = true })
vim.keymap.set("n", "gr", close_on_select(vim.lsp.buf.references), { noremap = true, silent = true })
