-- Reference: https://github.com/omerxx/dotfiles/blob/master/rex/init.lua
rex.bind("ctrl+a>c", "client.tab.new")
rex.bind("ctrl+a>z", "pane.zoom")
rex.bind("ctrl+a>t", "client.toolbar.reveal")

rex.bind("ctrl+a>shift+\\", "pane.split.right")
rex.bind("ctrl+a>-", "pane.split.down")

rex.bind("ctrl+a>[", "pane.copy_mode.enter")

rex.bind("ctrl+a>space", "pane.balance")

rex.bind("shift+left", "client.tab.previous")
rex.bind("shift+right", "client.tab.next")
rex.bind("ctrl+a>,", "client.tab.rename")

rex.bind("ctrl+shift+left", "client.tab.move.backward")
rex.bind("ctrl+shift+right", "client.tab.move.forward")

local window_selection_binding = function()
  -- Ctrl+A is the normal-mode prefix; keep the existing modal bindings below.
  for index = 1, 9 do
    rex.bind("ctrl+a>" .. index, "client.tab.goto", { index = index })
  end
end

local sesh_pick_binding = function()
  rex.action({
    name = "sesh_pick",
    title = "Sesh Picker",
    category = "Sessions",
    run = function(ctx)
      local result, err = rex.session.new_layer({
        bounds = { 0.1, 0.1, 0.8, 0.8 },
        focus = true,
        layout = rex.layout.block({
          flavor = "com.superlogical.terminal.shell",
          options = {
            command = {
              "/usr/bin/env",
              "SESH_REX_CLIENT=" .. (ctx.client_id or ""),
              "/bin/sh",
              "-c",
              'exec "$HOME/.local/share/mise/shims/sesh" picker',
            },
          },
        }),
      })
      if not result then
        error(err, 1)
      end
    end,
  })
  rex.bind("cmd+o", "sesh_pick")
end

local rex_nvim_binding = function()
  -- Rex-neovim navigational bindings
  local data = os.getenv('XDG_DATA_HOME') or (os.getenv('HOME') .. '/.local/share')
  -- if using pack
  local plugin = data .. '/nvim/site/pack/core/opt/rex-navigator.nvim'

  local ok, err = pcall(function()
    dofile(plugin .. '/rex/navigator.lua').setup()
  end)
  if not ok then
    rex.log('warn', 'rex-navigator not loaded: ' .. tostring(err))
  end
end

window_selection_binding()
sesh_pick_binding()
rex_nvim_binding()
