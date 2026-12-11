local prefix = "ctrl+b"

-- Send a literal ctrl+b to the shell by pressing prefix twice
rex.bind(prefix .. ">" .. prefix, "pane.send_key", { key = "ctrl+b" })

-- Splits (Herdr defaults: | and _)
rex.bind(prefix .. ">v", "pane.split", { direction = "right" })
rex.bind(prefix .. ">-", "pane.split", { direction = "down" })

-- Pane navigation & management
rex.bind(prefix .. ">h", "pane.focus", { direction = "left" })
rex.bind(prefix .. ">j", "pane.focus", { direction = "down" })
rex.bind(prefix .. ">k", "pane.focus", { direction = "up" })
rex.bind(prefix .. ">l", "pane.focus", { direction = "right" })
rex.bind(prefix .. ">]", "pane.focus_next")
rex.bind(prefix .. ">[", "pane.focus_previous")
rex.bind(prefix .. ">z", "pane.zoom") -- Herdr prefix +
rex.bind(prefix .. ">x", "pane.close")
rex.bind(prefix .. ">shift+v", "pane.copy_mode.enter")

-- Tabs / Windows & Workspaces (Sessions)
rex.bind(prefix .. ">c", "client.tab.new")
rex.bind(prefix .. ">r", "client.tab.rename")
rex.bind(prefix .. ">shift+q", "client.tab.close")
rex.bind(prefix .. ">g", "session.switch") -- Herdr workspace/goto picker

-- Config reload
rex.bind(prefix .. ">shift+r", "client.config.reload")

-- Shortcuts from config.ini, written the way a configuration file spells them.
-- Paste them into your init.lua, then remove them from config.ini.

rex.mode("copy", { exclusive = true })

rex.unbind("ctrl+r", "client.config.reload")
rex.unbind("ctrl+c", "pane.copy")
rex.unbind("ctrl+g", "client.favorite.goto")
