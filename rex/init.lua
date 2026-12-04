-- Rex keybindings (prefix ctrl+space), carried over from the old tmux setup.

-- Prefix pass-through
rex.bind("ctrl+space>ctrl+space", "pane.send_key", { key = "ctrl+space" })

-- Windows / tabs
rex.bind("ctrl+space>ctrl+p", "client.tab.previous")
rex.bind("ctrl+space>ctrl+n", "client.tab.next")
rex.bind("ctrl+space>c", "client.tab.new")

-- Pane focus
rex.bind("ctrl+space>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+space>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+space>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+space>l", "pane.focus", { direction = "right" })

-- Splits
rex.bind("ctrl+space>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+space>-", "pane.split", { direction = "down" })

-- New tab
rex.bind("ctrl+space>shift+f", "client.tab.new")

-- Repeat mode: keep moving between panes without re-pressing the prefix
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+space>r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")
rex.bind("repeat/h", "pane.focus", { direction = "left" })
rex.bind("repeat/j", "pane.focus", { direction = "down" })
rex.bind("repeat/k", "pane.focus", { direction = "up" })
rex.bind("repeat/l", "pane.focus", { direction = "right" })
rex.bind("repeat/shift+f", "client.tab.new")
