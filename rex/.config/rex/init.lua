rex.bind("ctrl+space>ctrl+space", "pane.send_key", { key = "ctrl+space" })
rex.bind("ctrl+space>l", "pane.send_key", { key = "ctrl+l" })
rex.bind("ctrl+space>s", "pane.split", { direction = "right" })
rex.bind("ctrl+space>shift+s", "pane.split", { direction = "down" })
rex.bind("ctrl+space>f", "session.switch")
rex.bind("ctrl+space>c", "com.superlogical.terminal.clear")
rex.bind("ctrl+space>shift+4", "session.rename")
rex.bind("ctrl+space>,", "client.tab.rename")
rex.bind("cmd+q", "client.tab.close")
for key, direction in pairs({ h = "left", j = "down", k = "up", l = "right" }) do
  rex.bind("ctrl+" .. key, function(ctx)
    local process = rex.block.call("com.superlogical.terminal", "process", { block_id = ctx.block_id })
    if not process then return false end
    local function handles_navigation(p)
      return p and (p.name == "nvim" or p.name == "vim" or p.name == "tmux")
    end
    if handles_navigation(process.foreground) then return false end
    for _, ancestor in ipairs(process.ancestors or {}) do
      if handles_navigation(ancestor) then return false end
    end
    assert(rex.session.focus_direction{ direction = direction })
    return true
  end)
end
