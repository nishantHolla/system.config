local keymaps_m = {}

local mod = "Mod4"
keymaps_m.mod_key = mod

keymaps_m.list = {
    ["Awesome"] = {
        {
            { mod }, "1",
            function()
                AwesomeWM.awesome.restart()
            end,
            "Restart awesome"
        },
        {
            { mod }, "2",
            function()
                AwesomeWM.awful.spawn("rofi -show window")
            end,
            "Show open clients"
        },
        {
            { mod }, "3",
            function()
                AwesomeWM.functions.power.lock(true)
            end,
            "Lock the computer and turn off the screen"
        },
        {
            { mod, "Shift" }, "3",
            function()
                AwesomeWM.functions.power.lock(false)
            end,
            "Lock the computer"
        },
        {
            { mod }, "4",
            function()
                AwesomeWM.awful.spawn("window-manager toggle-bar")
            end,
            "Lock the computer and turn off the screen"
        },
        {
            { mod }, "Escape",
            function()
                AwesomeWM.functions.power.select()
            end
        },
    },

    ["Brightness Controls"] = {
        {
            {}, "XF86MonBrightnessUp",
            function()
                AwesomeWM.functions.brightness.increase()
            end,
            "Increase brightness"
        },
        {
            { mod }, "F4",
            function()
                AwesomeWM.functions.brightness.increase()
            end,
            "Increase brightness (Function key)"
        },
        {
            {}, "XF86MonBrightnessDown",
            function()
                AwesomeWM.functions.brightness.decrease()
            end,
            "Decrease brightness"
        },
        {
            { mod }, "F3",
            function()
                AwesomeWM.functions.brightness.decrease()
            end,
            "Decrease brightness (Function key)"
        },
    },

    ["Volume Controls"] = {
        {
            {}, "XF86AudioRaiseVolume",
            function()
                AwesomeWM.functions.volume.increase()
            end,
            "Increase volume"
        },
        {
            { mod }, "F7",
            function()
                AwesomeWM.functions.volume.increase()
            end,
            "Increase volume (Function key)"
        },
        {
            {}, "XF86AudioLowerVolume",
            function()
                AwesomeWM.functions.volume.decrease()
            end,
            "Decrease volume"
        },
        {
            { mod }, "F6",
            function()
                AwesomeWM.functions.volume.decrease()
            end,
            "Decrease volume (Function key)"
        },
        {
            {}, "XF86AudioMute",
            function()
                AwesomeWM.functions.volume.toggle()
            end,
            "Toggle volume"
        },
        {
            { mod }, "F5",
            function()
                AwesomeWM.functions.volume.toggle()
            end,
            "Toggle volume (Function key)"
        },
    },

    ["Player Controls"] = {
        {
            {}, "XF86AudioPrev",
            function()
                AwesomeWM.functions.player.previous()
            end,
            "Play pervious"
        },
        {
            { mod }, "F8",
            function()
                AwesomeWM.functions.player.previous()
            end,
            "Play pervious (Function key)"
        },
        {
            {}, "XF86AudioNext",
            function()
                AwesomeWM.functions.player.next()
            end,
            "Play next"
        },
        {
            { mod }, "F10",
            function()
                AwesomeWM.functions.player.next()
            end,
            "Play next (Function key)"
        },
        {
            {}, "XF86AudioPlay",
            function()
                AwesomeWM.functions.player.toggle()
            end,
            "Toggle player"
        },
        {
            { mod }, "F9",
            function()
                AwesomeWM.functions.player.toggle()
            end,
            "Toggle player (Function key)"
        },
    },

    ["Applications"] = {
        {
            { mod }, "Return",
            function()
                AwesomeWM.awful.spawn.with_shell("terminal")
            end,
            "Spawn " .. AwesomeWM.values.terminal
        },
        {
            { mod }, "'",
            function()
                AwesomeWM.awful.spawn(AwesomeWM.values.browser)
            end,
            "Spawn " .. AwesomeWM.values.browser
        },
        {
            { mod }, ";",
            function()
                AwesomeWM.awful.spawn(AwesomeWM.values.file_manager)
            end,
            "Spawn " .. AwesomeWM.values.file_manager
        },
        {
            { mod }, "space",
            function()
                AwesomeWM.awful.spawn.with_shell("launcher")
            end,
            "Launcher"
        },
        {
            { mod }, "Print",
            function()
                AwesomeWM.awful.spawn("flameshot gui")
            end,
            "Take screenshot"
        },
        {
            { mod }, "F12",
            function()
                AwesomeWM.awful.spawn("flameshot gui")
            end,
            "Take screenshot (Function key)"
        },
        {
            { mod }, "F11",
            function()
                AwesomeWM.awful.spawn("screen-record")
            end,
            "Toggle recording"
        }
    },

    ["Client Movement"] = {
        {
            { mod }, "h",
            function()
                AwesomeWM.awful.client.focus.bydirection("left")
            end,
            "Move focus to left client"
        },
        {
            { mod }, "j",
            function()
                AwesomeWM.awful.client.focus.bydirection("down")
            end,
            "Move focus to bottom client"
        },
        {
            { mod }, "k",
            function()
                AwesomeWM.awful.client.focus.bydirection("up")
            end,
            "Move focus to top client"
        },
        {
            { mod }, "l",
            function()
                AwesomeWM.awful.client.focus.bydirection("right")
            end,
            "Move focus to right client"
        },
        {
            { mod }, "i",
            function()
                AwesomeWM.awful.client.focus.byidx(-1)
            end,
            "Move focus to previous client"
        },
        {
            { mod }, "o",
            function()
                AwesomeWM.awful.client.focus.byidx(1)
            end,
            "Move focus to next client"
        },
    },

    ["Client Management"] = {
        {
            { mod }, "c",
            function()
                AwesomeWM.functions.client.close()
            end,
            "Close client"
        },
        {
            { mod, "Shift" }, "c",
            function()
                AwesomeWM.functions.client.toggle_property("not_to_kill")
            end,
            "Toggle not_to_kill property"
        },
        {
            { mod }, "v",
            function()
                AwesomeWM.functions.client.toggle_property("floating")
            end,
            "Toggle floating property"
        },
        {
            { mod, "Shift" }, "v",
            function()
                AwesomeWM.functions.client.toggle_property("ontop")
            end,
            "Toggle ontop property"
        },
        {
            { mod }, "b",
            function()
                AwesomeWM.functions.client.toggle_property("sticky")
            end,
            "Toggle sticky property"
        },
        {
            { mod }, "n",
            function()
                AwesomeWM.functions.client.toggle_property("fullscreen")
            end,
            "Toggle fullscreen property"
        },
        {
            { mod, "Shift" }, "h",
            function()
                AwesomeWM.awful.client.swap.bydirection("left")
            end,
            "Swap client with left"
        },
        {
            { mod, "Shift" }, "j",
            function()
                AwesomeWM.awful.client.swap.bydirection("down")
            end,
            "Swap client with bottom"
        },
        {
            { mod, "Shift" },  "k",
            function()
                AwesomeWM.awful.client.swap.bydirection("up")
            end,
            "Swap client with top"
        },
        {
            { mod, "Shift" }, "l",
            function()
                AwesomeWM.awful.client.swap.bydirection("right")
            end,
            "Swap client with right"
        },
        {
            { mod }, "minus",
            function()
                AwesomeWM.awful.tag.incmwfact(-0.05)
            end,
            "Decrease master client size"
        },
        {
            { mod }, "equal",
            function()
                AwesomeWM.awful.tag.incmwfact(0.05)
            end,
            "Increase master client size"
        },
        {
            { mod, "Shift" }, "minus",
            function()
                AwesomeWM.awful.tag.incmaster(-1, nil, true)
            end,
            "Decrease master client count"
        },
        {
            { mod, "Shift" }, "equal",
            function()
                AwesomeWM.awful.tag.incmaster(1, nil, true)
            end,
            "Increase master client count"
        }
    },

    ["Floating Clients"] = {
        {
            { mod }, "Right",
            function()
                AwesomeWM.client.focus:relative_move(AwesomeWM.values.client_geometry_step, 0, 0, 0)
            end,
            "Move client right"
        },
        {
            { mod }, "Down",
            function()
                AwesomeWM.client.focus:relative_move(0, AwesomeWM.values.client_geometry_step, 0, 0)
            end,
            "Move client down"
        },
        {
            { mod }, "Left",
            function()
                AwesomeWM.client.focus:relative_move(-1 * AwesomeWM.values.client_geometry_step, 0, 0, 0)
            end,
            "Move client left"
        },
        {
            { mod }, "Up",
            function()
                AwesomeWM.client.focus:relative_move(0, -1 * AwesomeWM.values.client_geometry_step, 0, 0)
            end,
            "Move client up"
        },
        {
            { mod, "Ctrl" }, "Right",
            function()
                AwesomeWM.client.focus:relative_move(0, 0, AwesomeWM.values.client_geometry_step, 0)
            end,
            "Increase width of the client"
        },
        {
            { mod, "Ctrl" }, "Left",
            function()
                AwesomeWM.client.focus:relative_move(0, 0, -1 * AwesomeWM.values.client_geometry_step, 0)
            end,
            "Decrease width of the client"
        },
        {
            { mod, "Ctrl" }, "Down",
            function()
                AwesomeWM.client.focus:relative_move(0, 0, 0, -1 * AwesomeWM.values.client_geometry_step)
            end,
            "Decrease height of the client"
        },
        {
            { mod, "Ctrl" }, "Up",
            function()
                AwesomeWM.client.focus:relative_move(0, 0, 0, AwesomeWM.values.client_geometry_step)
            end,
            "Increase height of the client"
        }
    },

    ["Tag Movement"] = {},

    ["Tag Management"] = {
        {
            { mod }, "Tab",
            function()
                AwesomeWM.functions.tags.cycle_layout(1)
            end,
            "Cycle tag layout to next"
        },
        {
            { mod, "Shift" }, "Tab",
            function()
                AwesomeWM.functions.tags.cycle_layout(-1)
            end,
            "Cycle tag layout to previous"
        }
    }
}

local add_tag_keymaps = function()
    for _, t in ipairs(AwesomeWM.values.tags) do
        table.insert(keymaps_m.list["Tag Movement"], {
            { mod }, t.key,
            function()
                AwesomeWM.functions.tags.move_to_tag(t.name)
            end,
            "Move to tag " .. t.name
        })

        table.insert(keymaps_m.list["Tag Movement"], {
            { mod, "Shift" }, t.key,
            function()
                AwesomeWM.functions.tags.move_client_to_tag(t.name)
            end,
            "Move current client to tag " .. t.name
        })
    end
end

local make_keymap = function(map, group_name)
    return AwesomeWM.awful.key(
        map[1], -- Modifier
        map[2], -- Key
        map[3], -- Callback
        { description = map[4], group = group_name }
    )
end

keymaps_m.get_client_buttons = function()
    local client_buttons = AwesomeWM.gears.table.join(
        AwesomeWM.awful.button({}, 1, function(client)
            client:emit_signal("request::activate", "mouse_click", { raise = true })
        end),
        AwesomeWM.awful.button({ keymaps_m.mod_key }, 1, function(client)
            client:emit_signal("request::activate", "mouse_click", { raise = true })
            AwesomeWM.awful.mouse.client.move(client)
        end),
        AwesomeWM.awful.button({ keymaps_m.mod_key }, 3, function(client)
            client:emit_signal("request::activate", "mouse_click", { raise = true })
            AwesomeWM.awful.mouse.client.resize(client)
        end),
        AwesomeWM.awful.button({ keymaps_m.mod_key }, 2, function(client)
            if not client or client.not_to_kill then return end
            client:kill()
        end)
    )

    return client_buttons
end

keymaps_m.init_keymaps = function()
    modkey = keymaps_m.mod_key
    add_tag_keymaps()

    local keymaps = {}
    for group_name, group_list in pairs(keymaps_m.list) do
        for _, map in pairs(group_list) do
            keymaps = AwesomeWM.gears.table.join(keymaps, make_keymap(map, group_name))
        end
    end
    AwesomeWM.root.keys(keymaps)

    AwesomeWM.notify.log_info("Initialized keymaps")
end

return keymaps_m
