local assets_m = {}

assets_m.asset_dir = AwesomeWM.values.config_dir .. "/assets"
assets_m.wallpapers_dir = assets_m.asset_dir .. "/wallpapers"

assets_m.default_wallpaper_path = function()
    return assets_m.wallpapers_dir .. "/default"
end

function file_exists(name)
    local f=io.open(name,"r")
    if f~=nil then io.close(f) return true else return false end
end

assets_m.get_wallpaper_path = function(tag)
    tag = tag or AwesomeWM.awful.screen.focused().selected_tag
    if not tag then
        return assets_m.default_wallpaper_path()
    end

    local path = assets_m.wallpapers_dir .. "/" .. tag.name
    if file_exists(path) then
        return path
    else
        return assets_m.default_wallpaper_path()
    end
end

return assets_m
