local notify_m = {}

notify_m.normal = function(title, text)
    AwesomeWM.naughty.notify({
        preset = AwesomeWM.naughty.config.presets.normal,
        title = title,
        text = text
    })
end

notify_m.low = function(title, text)
    AwesomeWM.naughty.notify({
        preset = AwesomeWM.naughty.config.presets.low,
        title = title,
        text = text
    })
end

notify_m.critical = function(title, text)
    AwesomeWM.naughty.notify({
        preset = AwesomeWM.naughty.config.presets.critical,
        title = title,
        text = text
    })
end

notify_m.log_info = function(msg)
    print("[INFO] " .. msg)
end

notify_m.log_error = function(msg)
    print("[ERRR] " .. msg)
end

notify_m.log_warning = function(msg)
    print("[WARN] " .. msg)
end

return notify_m
