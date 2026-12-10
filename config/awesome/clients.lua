local clients_m = {}

clients_m.get_client_count = function()
    local local_count = #(AwesomeWM.awful.screen.focused().selected_tag:clients())
    local global_count = #(AwesomeWM.client.get())

    return { local_count = local_count, global_count = global_count }
end

clients_m.get_client_property_str = function()
    client = AwesomeWM.client.focus
    if not client then
        return ""
    end

    local text = ""
    local property_count = 0

    if client.not_to_kill then
        text = text .. "N"
        property_count = property_count + 1
    end

    if client.floating then
        if property_count > 0 then text = text .. " | " end
        text = text .. "F"
        property_count = property_count + 1
    end

    if client.fullscreen then
        if property_count > 0 then text = text .. " | " end
        text = text .. "M"
        property_count = property_count + 1
    end

    if client.sticky then
        if property_count > 0 then text = text .. " | " end
        text = text .. "S"
        property_count = property_count + 1
    end

    if client.ontop then
        if property_count > 0 then text = text .. " | " end
        text = text .. "O"
        property_count = property_count + 1
    end

    return text
end

clients_m.update_client_count = function()
    local counts = clients_m.get_client_count()
    local counts_str = string.format("%d:%d", counts.local_count, counts.global_count)
    local command = string.format("window-manager set client_count_str %s", counts_str)
    AwesomeWM.awful.spawn(command)
end

clients_m.update_client_properties = function()
    local property_str = clients_m.get_client_property_str()
    local command = string.format("window-manager set client_property_str \"%s\"", property_str)
    AwesomeWM.awful.spawn(command)
end

clients_m.init_clients = function()
    AwesomeWM.awful.rules.rules = {
        {
            rule = {},
            description = "Rule for all clients",
            properties = {
                border_width = AwesomeWM.beautiful.border_width,
                border_color = AwesomeWM.beautiful.border_normal,
                focus = AwesomeWM.awful.client.focus.filter,
                raise = true,
                buttons = AwesomeWM.keymaps.get_client_buttons(),
                screen = AwesomeWM.awful.screen.preferred,
                placement = AwesomeWM.awful.placement.no_overlap + AwesomeWM.awful.placement.no_offscreen,
                size_hints_honor = true,
            },
        },
        {
            rule = { class = "Dragon" },
            description = "Rule for dragon drop",
            properties = {
                floating = true,
                ontop = true,
                placement = AwesomeWM.awful.placement.top_right,
            },
            callback = function(c)
                c:connect_signal("property::size", function()
                    AwesomeWM.awful.placement.top_right(c, { honor_workarea = true })
                end)
            end,
        },
    }

    AwesomeWM.client.connect_signal("unmanage", function(client)
        clients_m.update_client_count()
        clients_m.update_client_properties()
    end)

    AwesomeWM.client.connect_signal("property::fullscreen", function(client)
        if client.fullscreen then
            AwesomeWM.awful.spawn("window-manager close-bar")
        else
            AwesomeWM.awful.spawn("window-manager open-bar")
        end
    end)

    AwesomeWM.client.connect_signal("manage", function(client)
        if AwesomeWM.awesome.startup
            and not client.size_hints.user_position
            and not client.size_hints.program_position
        then
            AwesomeWM.awful.placement.no_offscreen(client)
        end

        clients_m.update_client_count()
        clients_m.update_client_properties()
    end)

    AwesomeWM.client.connect_signal("mouse::enter", function(client)
        client:emit_signal("request::activate", "mouse_enter", {raise = false})
    end)

    AwesomeWM.client.connect_signal("focus", function(client)
        AwesomeWM.functions.client.apply_border_color(client)
        clients_m.update_client_properties()
    end)

    AwesomeWM.client.connect_signal("unfocus", function(client)
        client.border_color = AwesomeWM.beautiful.border_normal
       clients_m.update_client_properties()
    end)
end

return clients_m
