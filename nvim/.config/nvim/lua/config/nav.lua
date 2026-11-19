local M = {}

function M.navigate(dir)
  local win = vim.api.nvim_get_current_win()
  vim.cmd('wincmd ' .. dir)
  if vim.api.nvim_get_current_win() == win then
    if vim.env.TMUX then
      local t = { h = 'L', j = 'D', k = 'U', l = 'R' }
      vim.fn.system({ 'tmux', 'select-pane', '-' .. t[dir] })
    elseif vim.env.REX_SESSION and vim.env.REX_BLOCK then
      local directions = { h = 'left', j = 'down', k = 'up', l = 'right' }
      local rex = vim.env.REX_BIN or vim.fn.exepath('rex')
      if rex == '' then
        rex = '/Applications/Rex.app/Contents/Helpers/Rex Server.rex/Contents/MacOS/rex'
      end
      vim.fn.system({ rex, 'api', 'call', 'session.focus_direction', vim.json.encode({
        session_id = vim.env.REX_SESSION,
        direction = directions[dir],
        wrap = false,
      }) })
    end
  end
end

return M
