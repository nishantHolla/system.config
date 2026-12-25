local functions_m = {}

-- Power

functions_m.power = {}

functions_m.power.shutdown = function()
    AwesomeWM.awful.spawn.with_shell("power-menu shutdown")
end

functions_m.power.restart = function()
    AwesomeWM.awful.spawn.with_shell("power-menu restart")
end

functions_m.power.logout = function()
    AwesomeWM.awful.spawn.with_shell("power-menu logout")
end

functions_m.power.lock = function(display_off)
    if display_off then
        AwesomeWM.awful.spawn.with_shell("power-menu lock-hard")
    else
        AwesomeWM.awful.spawn.with_shell("power-menu lock-soft")
    end
end

functions_m.power.sleep = function()
    AwesomeWM.awful.spawn.with_shell("power-menu sleep")
end

functions_m.power.select = function()
    AwesomeWM.awful.spawn.easy_async("power-menu select", function(stdout, stderr, error_reason, exit_code)
        if stdout == "shutdown\n" then
            functions_m.power.shutdown()
        elseif stdout == "restart\n" then
            functions_m.power.restart()
        elseif stdout == "logout\n" then
            functions_m.power.logout()
        elseif stdout == "sleep\n" then
            functions_m.power.sleep()
        elseif stdout == "lock\n" then
            functions_m.power.lock()
        end
    end)
end

-- Brightness

functions_m.brightness = {}

functions_m.brightness.run = function(command)
    AwesomeWM.awful.spawn.easy_async("brightness " .. command, function(stdout, stderr, reason, exit_code)
        if exit_code ~= 0 then
            return
        end

        local brightness_level = stdout:sub(1, -2)
        local level_cmd = string.format("window-manager set brightness_level_str \"%s\"", brightness_level)
        AwesomeWM.awful.spawn(level_cmd)
    end)
end

functions_m.brightness.increase = function()
    functions_m.brightness.run("set 5%+")
end

functions_m.brightness.decrease = function()
    functions_m.brightness.run("set 5%-")
end

-- Volume

functions_m.volume = {}

functions_m.volume.run = function(command)
    AwesomeWM.awful.spawn.easy_async("volume " .. command, function(stdout, stderr, reason, exit_code)
        if exit_code ~= 0 then
            return
        end

        local volume_level = stdout:sub(1, -2)
        local level_cmd = string.format("window-manager set volume_level_str \"%s\"", volume_level)
        AwesomeWM.awful.spawn(level_cmd)
    end)
end

functions_m.volume.increase = function()
    functions_m.volume.run("set 5%+")
end

functions_m.volume.decrease = function()
    functions_m.volume.run("set 5%-")
end

functions_m.volume.toggle = function()
    functions_m.volume.run("set toggle")
end

-- Player

functions_m.player = {}

functions_m.player.run = function(command)
    AwesomeWM.awful.spawn("player " .. command)
end

functions_m.player.previous = function()
    functions_m.player.run("previous")
end

functions_m.player.next = function()
    functions_m.player.run("next")
end

functions_m.player.toggle = function()
    functions_m.player.run("toggle")
end

-- Client

functions_m.client = {}

functions_m.client.close = function()
    if not AwesomeWM.client.focus then
        return
    end

    if AwesomeWM.client.focus.not_to_kill then
        return
    end

    AwesomeWM.client.focus:kill()
end

functions_m.client.toggle_property = function(prop)
    local focused_client = AwesomeWM.client.focus
    local focused_tag = AwesomeWM.awful.screen.focused().selected_tag

    if focused_client == nil or focused_tag == nil then
        return
    end

    focused_client[prop] = not focused_client[prop]
    if focused_client.sticky == false then
        focused_client:move_to_tag(focused_tag)
    end

    functions_m.client.apply_border_color(focused_client)
    AwesomeWM.clients.update_client_properties()
end

functions_m.client.apply_border_color = function(client)
    client = client or AwesomeWM.client.focus
    if client == nil then
        return
    end

    if client.not_to_kill then
        client.border_color = AwesomeWM.beautiful.white
    elseif client.floating then
        client.border_color = AwesomeWM.beautiful.border_floating
    elseif client.sticky then
        client.border_color = AwesomeWM.beautiful.border_sticky
    elseif client.fullscreen then
        client.border_color = AwesomeWM.beautiful.border_fullscreen
    else
        client.border_color = AwesomeWM.beautiful.border_focus
    end
end

-- Tags

functions_m.tags = {}

functions_m.tags.cycle_layout = function(order)
    AwesomeWM.awful.layout.inc(order)
end

functions_m.tags.find_tag_by_name = function(name)
    local tags = AwesomeWM.awful.screen.focused().tags
    for i, tag in ipairs(tags) do
        if tag.name == name then
            return tag
        end
    end

    return nil
end

-- Flash the eww workspace widget. Each tag is sent as its name plus a state:
-- "." focused, "+" occupied, "-" empty
functions_m.tags.show_workspace = function()
    local states = {}
    for _, tag in ipairs(AwesomeWM.awful.screen.focused().tags) do
        local state = "-"
        if tag.selected then
            state = "."
        elseif #tag:clients() > 0 then
            state = "+"
        end
        table.insert(states, tag.name .. state)
    end

    AwesomeWM.awful.spawn({ "window-manager", "show-workspace", table.concat(states, " ") })
end

functions_m.tags.move_to_tag = function(tag_name)
    local tag = functions_m.tags.find_tag_by_name(tag_name)
    if tag == nil then
        return
    end
    tag:view_only()

    local screen = AwesomeWM.mouse.screen or AwesomeWM.awful.screen.focus()
    AwesomeWM.theme.set_wallpaper(screen)
    AwesomeWM.clients.update_client_count()
    functions_m.tags.show_workspace()
end

functions_m.tags.move_client_to_tag = function(tag_name)
    local tag = functions_m.tags.find_tag_by_name(tag_name)
    if not tag then
        return
    end

    local client = AwesomeWM.client.focus
    if not client then
        return
    end
    client:tags({tag})
    tag:view_only()
    AwesomeWM.clients.update_client_count()
    functions_m.tags.show_workspace()
end

-- Global

functions_m.init_error_handling = function()
    -- Startup errors
    if AwesomeWM.awesome.startup_errors then
        AwesomeWM.notify.critical(
            "Startup error occured",
            AwesomeWM.awesome.startup_errors
        )
    end

    -- Runtime errors
    do
        local in_error = false
        AwesomeWM.awesome.connect_signal("debug::error", function(err)
            if in_error then return end
            in_error = true

            AwesomeWM.notify.critical(
                "Runtime error occured",
                tostring(err)
            )
            in_error = false
        end)
    end

    AwesomeWM.notify.log_info("Initialized error handling")
end

return functions_m
