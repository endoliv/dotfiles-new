hl.monitor({
  output = "",
  mode = "highres",
  position = "auto",
  scale = "1",
})

hl.config({
  general = {
    gaps_in = 0,
    gaps_out = 0,
    border_size = 0,          -- no borders
    resize_on_border = false,
    allow_tearing = true,             -- scoped to games via window rule in rules.lua
    layout = "dwindle",
  },

  input = {
    kb_layout = "br",
    follow_mouse = 1,
    numlock_by_default = true,
    sensitivity = 0,
    touchpad = {
      natural_scroll = true,
    },
  },

  decoration = {
    rounding = 0,             -- no rounded corners
    active_opacity = 1,
    inactive_opacity = 1,
    shadow = {
        enabled = false,      -- no shadows
    },
    blur = {
        enabled = false,      -- no blur
    },
  },

  animations = {
    enabled = false,          -- no animations
  },

  dwindle = {
    preserve_split = true,
  },

  master = {
    new_status = "master",
  },

  misc = {
    force_default_wallpaper = 0,
    disable_hyprland_logo = 1,
  },
})

hl.gesture({
  fingers = 3,
  direction = "horizontal",
  action = "workspace",
})
