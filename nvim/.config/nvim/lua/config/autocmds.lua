-- Highlight when yanking text
vim.api.nvim_create_autocmd('TextYankPost', {
  callback = function()
    vim.highlight.on_yank()
  end,
})

-- Auto-start Obsession so tmux-resurrect can restore nvim sessions
vim.api.nvim_create_autocmd('VimEnter', {
  callback = function()
    local block = vim.env.REX_BLOCK
    if block and block:match('^block:[0-9a-f-]+$') and not vim.env.TMUX then
      if vim.env.NVIM or #vim.api.nvim_list_uis() == 0 then
        return
      end

      local state = vim.env.XDG_STATE_HOME
      if not state or state == '' then
        state = vim.env.HOME .. '/.local/state'
      end
      local directory = vim.fn.resolve(state .. '/rex/nvim')
      local session = directory .. '/' .. block .. '.vim'
      if vim.v.this_session ~= '' and vim.fn.resolve(vim.v.this_session) ~= session then
        return
      end
      vim.api.nvim_create_autocmd('User', {
        pattern = 'ObsessionPre',
        callback = function()
          if vim.g.this_obsession and vim.fn.resolve(vim.g.this_obsession) == session then
            vim.opt.sessionoptions:remove 'terminal'
          end
        end,
      })
      if vim.v.this_session == '' then
        vim.fn.mkdir(directory, 'p', 448)
        vim.cmd('Obsession ' .. vim.fn.fnameescape(session))
      end
      vim.api.nvim_create_autocmd('VimLeave', {
        once = true,
        callback = function()
          if vim.v.dying == 0 then
            vim.fn.delete(session)
          end
        end,
      })
      return
    end

    if vim.v.this_session == '' then
      vim.cmd 'Obsession'
    end
  end,
})
