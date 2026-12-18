-- Reference: https://github.com/omerxx/dotfiles/blob/master/rex/init.lua
rex.bind("ctrl+a>c", "client.tab.new")
rex.bind("ctrl+a>z", "pane.zoom")
rex.bind("ctrl+a>t", "client.toolbar.reveal")

rex.bind("ctrl+h", "pane.focus.left")
rex.bind("ctrl+j", "pane.focus.down")
rex.bind("ctrl+k", "pane.focus.up")
rex.bind("ctrl+l", "pane.focus.right")

rex.bind("ctrl+a>v", "pane.split.right")
rex.bind("ctrl+a>s", "pane.split.down")

rex.bind("shift+left", "client.tab.previous")
rex.bind("shift+right", "client.tab.next")

rex.bind("ctrl+a>r", "client.tab.rename")

rex.bind("ctrl+a>shift+'", "session.switch")


