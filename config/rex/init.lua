rex.bind("cmd+k", "com.superlogical.terminal.clear")
rex.bind("shift+cmd+k", "session.switch")

rex.bind("ctrl+b>ctrl+b", "pane.send_key", { key = "ctrl+b" })

rex.bind("ctrl+b>s", "session.switch")
rex.bind("ctrl+b>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+b>-", "pane.split", { direction = "down" })
rex.bind("ctrl+b>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+b>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+b>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+b>l", "pane.focus", { direction = "right" })
rex.bind("ctrl+b>shift+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("ctrl+b>shift+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("ctrl+b>shift+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("ctrl+b>shift+l", "pane.resize", { amount = 5, direction = "right" })
rex.bind("ctrl+b>c", "client.tab.new")
rex.bind("alt+,", "client.tab.previous")
rex.bind("alt+.", "client.tab.next")
rex.bind("alt+1", "client.tab.goto", { index = 1 })
rex.bind("alt+2", "client.tab.goto", { index = 2 })
rex.bind("alt+3", "client.tab.goto", { index = 3 })
rex.bind("alt+4", "client.tab.goto", { index = 4 })
rex.bind("alt+5", "client.tab.goto", { index = 5 })
rex.bind("ctrl+b>ctrl+k", "pane.send_key", { key = "ctrl+l" })
rex.bind("ctrl+b>r", "client.config.reload")

rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+b>ctrl+r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")
rex.bind("repeat/shift+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("repeat/shift+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("repeat/shift+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("repeat/shift+l", "pane.resize", { amount = 5, direction = "right" })

rex.bind("cmd+right", "pane.focus_next")
rex.bind("cmd+left", "pane.focus_previous")
rex.bind("shift+cmd+left", "client.tab.move", { direction = "backward" })
rex.bind("shift+cmd+right", "client.tab.move", { direction = "forward" })
rex.bind("alt+backspace", "pane.send_key", { key = "ctrl+w" })

rex.bind("alt+cmd+left", "pane.send_key", { key = "alt+h" })
rex.bind("alt+cmd+down", "pane.send_key", { key = "alt+j" })
rex.bind("alt+cmd+up", "pane.send_key", { key = "alt+k" })
rex.bind("alt+cmd+right", "pane.send_key", { key = "alt+l" })
rex.bind("shift+enter", "pane.send_key", { key = "alt+enter" })
rex.bind("ctrl+b>z", "pane.zoom")
rex.action{
  name = "sakura_sidebar",
  title = "Import Sakura for the sidebar and tabs",
  run = function()
    rex.client.queue("client.setting.interface.appearance.scheme", { value = "dark" })
    rex.client.queue("client.theme.import", { path = os.getenv("HOME") .. "/.macfiles/config/rex/Sakura" })
    rex.client.queue("client.setting.interface.appearance.tint", { value = true })
    rex.client.queue("client.setting.interface.tabs.shell_icon_theme", { value = "theme_accent" })
  end,
}
rex.action{
  name = "ryu_sakura",
  title = "Apply Sakura font and spacing",
  run = function()
    rex.client.queue("client.setting.interface.appearance.scheme", { value = "dark" })
    rex.client.queue("client.setting.terminal.typography.font", { value = "JetBrains Mono" })
    rex.client.queue("client.setting.interface.pane_padding.horizontal", { value = 12 })
    rex.client.queue("client.setting.interface.pane_padding.vertical", { value = 8 })
    rex.client.queue("client.setting.interface.inactive_panes.content_opacity", { reset = true })
    rex.client.queue("client.setting.interface.inactive_panes.content_opacity", { decrease = 1 })
    rex.client.queue("client.setting.terminal.titles.prefer_generated", { value = false })
    rex.client.queue("client.setting.interface.tabs.shell_icon_theme", { value = "theme_accent" })
    for _, state in ipairs({ "working", "blocked", "done", "error" }) do
      rex.client.queue("client.setting.notifications.activity.status_" .. state, { tabs = true })
    end
  end,
}
rex.bind("ctrl+b>m", "ryu_sakura")
rex.action{
  name = "ryu_openmono",
  title = "Use OpenMono, the font of the Blood website",
  run = function()
    rex.client.queue("client.setting.terminal.typography.font", { value = "OpenMono Nerd" })
  end,
}
rex.bind("ctrl+b>o", "ryu_openmono")
