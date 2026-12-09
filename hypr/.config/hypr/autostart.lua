-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/configuring/core/autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
hl.on("hyprland.start", function () 
  hl.exec_cmd("systemctl --user start hyprpolkitagent")

  --starting otd
  hl.exec_cmd("otd-gui --minimized")

  --starting noctalia
  hl.exec_cmd("noctalia")

  -- starting hyprpm shaders
  hl.exec_cmd("hyprpm reload -n")

  -- starting hypridle
  hl.exec_cmd("hypridle")

  --some screensharing fix:
  hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
end)
  
  --cursor theme
  hl.exec_cmd("hyprctl setcursor Calcite-Cursors 24")

