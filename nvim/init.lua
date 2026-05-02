require("jisan")

vim.api.nvim_set_hl(0, "Normal",      { bg = nil })
vim.api.nvim_set_hl(0, "NormalNC",    { bg = nil })
vim.api.nvim_set_hl(0, "EndOfBuffer", { bg = nil })
vim.api.nvim_set_hl(0, "SignColumn",  { bg = nil })
vim.api.nvim_set_hl(0, "VertSplit",   { bg = nil })

vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('jisan-highlight-yank', { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
})
