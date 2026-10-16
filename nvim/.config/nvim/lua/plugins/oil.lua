require('oil').setup {
  columns = { 'icon' },
  delete_to_trash = false,
}

vim.api.nvim_create_autocmd('FileType', {
  pattern = 'oil',
  callback = function(event)
    vim.b[event.buf].snacks_main = true
  end,
})
