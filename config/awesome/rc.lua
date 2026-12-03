AwesomeWM = {}

-- https://github.com/awesomeWM/awesome/issues/4029
local lgi = require("lgi")
local Gio = lgi.Gio
local GioUnix = lgi.GioUnix

if not Gio.UnixInputStream and GioUnix then
    Gio.UnixInputStream = GioUnix.InputStream
    Gio.UnixOutputStream = GioUnix.OutputStream
end

-- Awesome modules

AwesomeWM.awesome = awesome
AwesomeWM.screen = screen
AwesomeWM.client = client
AwesomeWM.root = root
AwesomeWM.mouse = mouse
AwesomeWM.luarocks = pcall(require, "luarocks.loader")
AwesomeWM.gears = require("gears")
AwesomeWM.awful = require("awful")
AwesomeWM.autofocus = require("awful.autofocus")
AwesomeWM.wibox = require("wibox")
AwesomeWM.beautiful = require("beautiful")
AwesomeWM.naughty = require("naughty")
AwesomeWM.menubar = require("menubar")
AwesomeWM.hotkeys_popup = require("awful.hotkeys_popup")
AwesomeWM.hotkeys_popup_keys = require("awful.hotkeys_popup.keys")

-- User modules

AwesomeWM.values = require("values")
AwesomeWM.assets = require("assets")
AwesomeWM.notify = require("notify")
AwesomeWM.functions = require("functions")
AwesomeWM.theme = require("theme")
AwesomeWM.display = require("display")
AwesomeWM.keymaps = require("keymaps")
AwesomeWM.clients = require("clients")

-- Init

AwesomeWM.functions.init_error_handling()
AwesomeWM.theme.init_theme()
AwesomeWM.values.init_values()
AwesomeWM.display.init_display()
AwesomeWM.keymaps.init_keymaps()
AwesomeWM.clients.init_clients()

-- Startup applications

AwesomeWM.awful.spawn.once("gnome-keyring-daemon --start --components=secrets")
AwesomeWM.awful.spawn.once("video-idle")
AwesomeWM.awful.spawn.once("udiskie")
AwesomeWM.awful.spawn.once("picom")
AwesomeWM.awful.spawn.once("display-watcher")

-- Tray apps only show up in the eww systray if it is already open when they
-- start, so open eww first and launch them once it is ready
AwesomeWM.awful.spawn.easy_async("window-manager open-bar", function()
  AwesomeWM.awful.spawn.once("blueman-applet")
  AwesomeWM.awful.spawn.once("flameshot")
  AwesomeWM.awful.spawn.once("kdeconnect-indicator")
  AwesomeWM.awful.spawn.once("nm-applet --indicator")
  AwesomeWM.awful.spawn.once("snixembed")
  AwesomeWM.awful.spawn.once("tailscale-systray")
end)
