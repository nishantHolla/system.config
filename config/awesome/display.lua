local display_m = {}

display_m.refresh = function()
    local screen = AwesomeWM.awful.screen.focused()
    AwesomeWM.theme.set_wallpaper(screen)
end

display_m.init_display = function()
    -- Re-set wallpaper when a screen's geometry changes
    AwesomeWM.screen.connect_signal("property::geometry", AwesomeWM.theme.set_wallpaper)

    local tags = {}
    for i, tag in ipairs(AwesomeWM.values.tags) do
        table.insert(tags, tag.name)
    end

    -- Run this function when a new screen connects
    AwesomeWM.awful.screen.connect_for_each_screen(function(s)
        -- Create tag table for the screen
        AwesomeWM.awful.tag(tags, s, AwesomeWM.awful.layout.layouts[1])
        AwesomeWM.theme.set_wallpaper(s)
    end)

    AwesomeWM.notify.log_info("Initialized screen")
end

return display_m
