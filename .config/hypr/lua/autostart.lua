hl.on("hyprland.start", function ()
  hl.exec_cmd("hyprpaper")
  hl.exec_cmd("dbus-update-activation-environment --systemd --all")
  hl.exec_cmd("systemctl --user import-environment QT_QPA_PLATFORMTHEME")
  hl.exec_cmd("systemctl --user start hyprpolkitagent")
  hl.exec_cmd("mako") -- Notification daemon
  hl.exec_cmd("hyprsunset") -- Blue light filter
  -- Clipboard manager (cliphist)
  hl.exec_cmd("wl-paste --type text --watch cliphist store")
  hl.exec_cmd("wl-paste --type image --watch cliphist store")
end)
