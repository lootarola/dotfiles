-- Highlight when yanking text
vim.api.nvim_create_autocmd('TextYankPost', {
  callback = function()
    vim.highlight.on_yank()
  end,
})

-- Auto-start Obsession so tmux-resurrect can restore nvim sessions
vim.api.nvim_create_autocmd('VimEnter', {
  callback = function()
    if vim.v.this_session == '' then
      vim.cmd 'Obsession'
    end
  end,
})
