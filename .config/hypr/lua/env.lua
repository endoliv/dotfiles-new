hl.env("XCURSOR_SIZE","24")
hl.env("HYPRCURSOR_SIZE","24")
hl.env("QT_QPA_PLATFORM","wayland;xcb")
hl.env("QT_QPA_SCREEN_SCALE_FACTOR","1")
hl.env("XDG_CURRENT_DESKTOP","Hyprland")
hl.env("XDG_SESSION_TYPE","wayland")
hl.env("XDG_SESSION_DESKTOP","Hyprland")
hl.env("GDK_BACKEND","wayland")

-- ── Intel iGPU / Gaming stability ─────────────────────────────────────
-- VA-API hardware video decoding (Intel)
hl.env("LIBVA_DRIVER_NAME", "iHD")          -- use intel-media-driver (iHD); fallback: "i965"
hl.env("VDPAU_DRIVER", "va_gl")             -- VDPAU via VA-API

-- Vulkan: prefer Intel discrete/iGPU ICD
hl.env("VK_ICD_FILENAMES", "/usr/share/vulkan/icd.d/intel_icd.x86_64.json")

-- SDL: prefer native Wayland; games that break on Wayland fall back to XWayland
hl.env("SDL_VIDEODRIVER", "wayland,x11")
hl.env("SDL_OZONE_PLATFORM", "wayland")

-- Wine / Proton: use XWayland to avoid crashes in DX9/DX10 games
hl.env("WINE_PREFER_WAYLAND", "0")

-- Stop DXVK/VKD3D from syncing with broken vsync paths
-- (DXVK_ASYNC removed: merged upstream in DXVK 1.10.3+, env var has no effect)
hl.env("PROTON_NO_ESYNC", "0")              -- keep esync ON (better perf); set 1 if crashes persist
hl.env("PROTON_NO_FSYNC", "0")              -- keep fsync ON; set 1 if crashes persist

-- Steam runtime
hl.env("STEAM_FORCE_DESKTOPUI_SCALING", "1")
