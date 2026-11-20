rex.bind("ctrl+space>ctrl+space", "pane.send_key", { key = "ctrl+space" })
rex.bind("ctrl+space>l", "pane.send_key", { key = "ctrl+l" })
rex.bind("ctrl+space>s", "pane.split", { direction = "right" })
rex.bind("ctrl+space>shift+s", "pane.split", { direction = "down" })
rex.bind("ctrl+space>f", "session.switch")
rex.bind("ctrl+space>c", "com.superlogical.terminal.clear")
rex.bind("ctrl+space>shift+4", "session.rename")
rex.bind("ctrl+space>,", "client.tab.rename")
rex.bind("cmd+q", "client.tab.close")
rex.action{
  name = "toggle_tab_bar",
  title = "Toggle Tab Bar",
  run = function()
    local result = assert(rex.exec({ "defaults", "read", "com.superlogical.rex", "Workspace.toolbarBehavior" }))
    local hidden = result.ok and result.stdout:match("^hidden%s*$") ~= nil
    rex.client.queue("client.setting.interface.toolbar.auto_hide_toolbar", {
      value = hidden and "always_show" or "hidden",
    })
  end,
}
rex.bind("cmd+s", "toggle_tab_bar")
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
