hl.window_rule({
  name = "move-hyprland-run",
  match = {
    class = "hyprland-run",
  },
  move = "20 monitor_h-120",
  float = true,
})

hl.window_rule({
  name = "fix-xwayland-drags",
  match = {
    class = "^$",
    title = "^$",
    xwayland = true,
    float = true,
    fullscreen = false,
    pin = false,
  },
  no_focus = true,
})

-- Auto-assign apps to fixed workspaces
local workspace_assignments = {
  ["^(firefox|chromium|brave)$"] = 2,   -- Browser / research
  ["^(obsidian|logseq|notion)$"] = 3,   -- Notes
  ["^(code|codium|nvim)$"]       = 4,   -- Editor / coding
  ["^(zathura|okular|evince)$"]  = 5,   -- PDF reader
  ["^(discord|telegram)$"]       = 9,   -- Communication
  ["^(Spotify|cmus)$"]           = 10,  -- Music
}

for class_pattern, ws in pairs(workspace_assignments) do
  hl.window_rule({
    match = { class = class_pattern },
    workspace = ws,
  })
end

-- ── Gaming: allow tearing for lower input latency ────────────────────
-- (blur/shadow/dim are already disabled globally in settings.lua)
local game_classes = {
  "steam_app.*",    -- all Steam games
  "steam",
  "lutris",
  "heroic",
  "gamescope",
  "osu!.*",
  "dota2",
  "csgo",
  "cs2",
  "minecraft.*",
}

for _, class in ipairs(game_classes) do
  hl.window_rule({
    match     = { class = class },
    immediate = true,   -- allow tearing for lower input latency
  })
end

-- Fullscreen windows: also tear for max responsiveness
hl.window_rule({
  name      = "fullscreen-tearing",
  match     = { fullscreen = true },
  immediate = true,
})

-- Steam: send main window to workspace 8; float overlay windows
hl.window_rule({
  match     = { class = "^steam$", title = "^Steam$" },
  workspace = 8,
})
hl.window_rule({
  name  = "steam-float",
  match = { class = "^steam$", title = "^(?!Steam$).*" },
  float = true,
})
