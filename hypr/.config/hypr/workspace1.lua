-- 1. All windows on Workspace 1 float by default
hl.window_rule({
  name = "ws1_all_float",
  match = { workspace = "1" },
  float = true,
})

-- 2. Floating collage: compact top strips, big bottom btop + metropolis, open center wallpaper
local ws1_panes = {
  {
    name = "ws1_cava",
    class = "^(ws1-cava)$",
    size = { "monitor_w*0.37", "monitor_h*0.14" },
    move = { "monitor_w*0.02", "monitor_h*0.05" },
    no_focus = true,
  },
  {
    name = "ws1_clock",
    class = "^(ws1-clock)$",
    size = { "monitor_w*0.20", "monitor_h*0.18" },
    move = { "monitor_w*0.40", "monitor_h*0.05" },
    no_focus = true,
  },
  {
    name = "ws1_matrix",
    class = "^(ws1-matrix)$",
    size = { "monitor_w*0.37", "monitor_h*0.14" },
    move = { "monitor_w*0.61", "monitor_h*0.05" },
    no_focus = true,
  },
  {
    name = "ws1_btop",
    class = "^(ws1-btop)$",
    size = { "monitor_w*0.48", "monitor_h*0.69" },
    move = { "monitor_w*0.015", "monitor_h*0.29" },
    no_focus = false,
  },
  {
    name = "ws1_metro",
    class = "^(ws1-metro)$",
    size = { "monitor_w*0.48", "monitor_h*0.69" },
    move = { "monitor_w*0.505", "monitor_h*0.29" },
    no_focus = true,
  },
}

for _, p in ipairs(ws1_panes) do
  hl.window_rule({
    name = p.name,
    match = { class = p.class },
    float = true,
    workspace = "1 silent",
    size = p.size,
    move = p.move,
    no_initial_focus = p.no_focus,
  })
end

-- 3. Direct commands (no hardcoded paths)
local function launch_ws1_dashboard()
  local cmds = {
    "kitty --class ws1-cava -e cava",
    "kitty --class ws1-clock -e tty-clock -c -D",
    "kitty --class ws1-matrix -e cmatrix -b",
    "kitty --class ws1-btop -o font_size=8 btop &",
    "kitty --class ws1-metro -o font_size=6.5 metropolis &",
  }
  for _, cmd in ipairs(cmds) do
    hl.exec_cmd(cmd)
  end
end

hl.on("hyprland.start", function()
  launch_ws1_dashboard()
end)
