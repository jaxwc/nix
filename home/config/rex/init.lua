-- tmux-style prefix (Hyper+S, same as the old tmux prefix)
local P = "ctrl+alt+shift+cmd+s"
local function bind(key, action, args) rex.bind(P .. ">" .. key, action, args) end

-- utilities
bind("r", "client.config.reload")
bind("shift+/", "client.palette.toggle") -- prefix ?
bind("/", "client.find.open")

-- tabs (tmux windows)
bind("c", "client.tab.new")
bind("n", "client.tab.next")
bind("p", "client.tab.previous")
bind(",", "client.tab.rename")
bind("w", "client.tab.close")
bind("shift+,", "client.tab.move.backward") -- prefix <
bind("shift+.", "client.tab.move.forward") -- prefix >
for i = 1, 9 do
  bind(tostring(i), "client.tab.goto", { index = i })
end

-- sessions
bind("o", "session.switch")
bind("shift+9", "session.previous") -- prefix (
bind("shift+0", "session.next") -- prefix )
bind("shift+n", "session.new")
bind("shift+4", "session.rename") -- prefix $
bind("shift+d", "session.close")

-- panes
bind("shift+\\", "pane.split", { direction = "right" }) -- prefix |
bind("-", "pane.split", { direction = "down" })
bind("h", "pane.focus", { direction = "left" })
bind("j", "pane.focus", { direction = "down" })
bind("k", "pane.focus", { direction = "up" })
bind("l", "pane.focus", { direction = "right" })
bind(";", "pane.focus_previous")
bind("m", "pane.zoom")
bind("x", "pane.close")
bind("=", "pane.balance")
bind("shift+[", "pane.move", { direction = "left" }) -- prefix {
bind("shift+]", "pane.move", { direction = "right" }) -- prefix }
bind("shift+1", "pane.move_to_new_tab") -- prefix ! (break-pane)
bind("f", "pane.float") -- float/dock the pane (popup-ish)

-- paths
bind("g", "pane.go_to_directory") -- fuzzy-pick a dir, open a tab there
bind("i", "pane.insert_path") -- fuzzy-pick a path, type it at the cursor

-- resize mode (tmux bind -r): prefix R, then hjkl; enter (or esc, built in) to leave
rex.mode("resize", { exclusive = true })
bind("shift+r", "client.mode.enter", { name = "resize" })
for key, dir in pairs({ h = "left", j = "down", k = "up", l = "right" }) do
  rex.bind("resize/" .. key, "pane.resize", { direction = dir })
  rex.bind("resize/shift+" .. key, "pane.resize", { direction = dir, amount = 15 })
end
rex.bind("resize/=", "pane.balance")
rex.bind("resize/enter", "client.mode.exit")

-- floating panes ------------------------------------------------------------
local TERMINAL = "com.superlogical.terminal"
local SHELL = "com.superlogical.terminal.shell"

-- the floating layer holding the focused pane, or nil if it's tiled
local function focused_layer(ctx)
  local view, err = rex.session.view{}
  if not view then error(err, 0) end
  for _, w in ipairs(view.windows) do
    for _, l in ipairs(w.layers or {}) do
      if l.kind == "floating" then
        for _, b in ipairs(l.blocks or {}) do
          if b.block_id == ctx.block_id then return l end
        end
      end
    end
  end
end

local function cwd_of(block_id)
  local r = block_id and rex.block.call(TERMINAL, "pwd", { block_id = block_id })
  if not (r and r.pwd) then return "" end
  return (r.pwd:gsub("^file://[^/]*", ""):gsub("%%(%x%x)", function(h) return string.char(tonumber(h, 16)) end))
end

local function clamp(v, lo, hi) return math.max(lo, math.min(hi, v)) end

-- open a new floating terminal in the focused pane's directory (tmux display-popup)
rex.action{
  name = "float_popup",
  title = "Open Floating Terminal",
  category = "Pane",
  args = { command = "array?" },
  run = function(ctx, args)
    local _, err = rex.session.new_layer{
      bounds = { 0.15, 0.1, 0.7, 0.8 },
      layout = { block = { flavor = SHELL, options = { cwd = cwd_of(ctx.block_id), command = args.command } } },
      focus = true,
    }
    if err then error(err, 0) end
  end,
}

-- snap the focused floating pane to a preset spot
local PLACES = {
  center = { 0.15, 0.1, 0.7, 0.8 },
  left = { 0, 0, 0.5, 1 },
  right = { 0.5, 0, 0.5, 1 },
  top = { 0, 0, 1, 0.5 },
  bottom = { 0, 0.5, 1, 0.5 },
  full = { 0.02, 0.02, 0.96, 0.96 },
}
rex.action{
  name = "float_place",
  title = "Place Floating Pane",
  category = "Pane",
  args = { at = "string" },
  run = function(ctx, args)
    local l = focused_layer(ctx)
    if not l then return end
    local _, err = rex.session.resize_layer{ layer_id = l.layer_id, bounds = assert(PLACES[args.at], "unknown place") }
    if err then error(err, 0) end
  end,
}

-- nudge (dx/dy) or grow (dw/dh) the focused floating pane, kept inside the window
rex.action{
  name = "float_adjust",
  title = "Move or Resize Floating Pane",
  category = "Pane",
  args = { dx = "number?", dy = "number?", dw = "number?", dh = "number?" },
  repeats = true,
  run = function(ctx, args)
    local l = focused_layer(ctx)
    if not l then return end
    local x, y, w, h = unpack(l.bounds)
    w = clamp(w + (args.dw or 0), 0.1, 1)
    h = clamp(h + (args.dh or 0), 0.1, 1)
    x = clamp(x + (args.dx or 0), 0, 1 - w)
    y = clamp(y + (args.dy or 0), 0, 1 - h)
    local _, err = rex.session.resize_layer{ layer_id = l.layer_id, bounds = { x, y, w, h } }
    if err then error(err, 0) end
  end,
}

bind("t", "float_popup") -- prefix t: floating shell here
bind("shift+g", "float_popup", { command = { "lazygit" } }) -- prefix G: lazygit popup

-- float mode: prefix F, then hjkl move, shift+hjkl resize, c/f/arrows snap; enter/esc leaves
rex.mode("float", { exclusive = true })
bind("shift+f", "client.mode.enter", { name = "float" })
local S = 0.05
for key, d in pairs({ h = { -S, 0 }, j = { 0, S }, k = { 0, -S }, l = { S, 0 } }) do
  rex.bind("float/" .. key, "float_adjust", { dx = d[1], dy = d[2] })
  rex.bind("float/shift+" .. key, "float_adjust", { dw = d[1], dh = -d[2] })
end
for key, at in pairs({ c = "center", f = "full", left = "left", right = "right", up = "top", down = "bottom" }) do
  rex.bind("float/" .. key, "float_place", { at = at })
end
rex.bind("float/d", "pane.float") -- dock it back into the layout
rex.bind("float/enter", "client.mode.exit")
