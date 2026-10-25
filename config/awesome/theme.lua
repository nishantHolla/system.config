local theme_m = {}
local b = AwesomeWM.beautiful

theme_m.default_font = "Inconsolata LGC Nerd Font Mono"
theme_m.font = theme_m.default_font .. " 12"

theme_m.white = "#F0F1DF"
theme_m.gray = "#2A2D30"
theme_m.black = "#080808"
theme_m.red = "#ff5189"
theme_m.purple = "#ae81ff"
theme_m.blue = "#74b2ff"
theme_m.green = "#36c692"
theme_m.yellow = "#e3c78a"
theme_m.orange = "#F5793B"

theme_m.xresources = require("beautiful.xresources")
theme_m.dpi = theme_m.xresources.apply_dpi

theme_m.init_theme = function()
    -- Font
    b.default_font = theme_m.default_font
    b.font = theme_m.font
    b.nerd_font = theme_m.default_font

    -- Colors
    b.white = theme_m.white
    b.gray = theme_m.gray
    b.black = theme_m.black
    b.red = theme_m.red
    b.purple = theme_m.purple
    b.blue = theme_m.blue
    b.green = theme_m.green
    b.yellow = theme_m.yellow
    b.orange = theme_m.orange

    -- Spacings
    b.useless_gap = theme_m.dpi(3)
    b.border_width = theme_m.dpi(3)

    -- Border Theme
    b.border_normal = b.black
    b.border_focus = b.red
    b.border_sticky = b.yellow
    b.border_marked = b.blue
    b.border_floating = b.purple
    b.border_fullscreen = b.orange

    -- Notification Theme
    b.notification_font = b.font
    b.notification_bg = b.black
    b.notification_fg = b.white
    b.notification_critical_bg = b.red
    b.notification_critical_fg = b.black
    b.notification_border_color = b.white
    b.notification_border_width = theme_m.dpi(20)
    b.notification_opacity = 0.7
    b.notification_width = 800
    b.notification_height = 300

    AwesomeWM.notify.log_info("Initialized theme")
end

theme_m.set_wallpaper = function(screen, wallpaper_path)
    screen = screen or AwesomeWM.awful.screen.focused()
    wallpaper_path = wallpaper_path or AwesomeWM.assets.get_wallpaper_path()

    AwesomeWM.gears.wallpaper.maximized(wallpaper_path, screen, false)
end

return theme_m
