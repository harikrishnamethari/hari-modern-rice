-- Autostart Services (Single notification daemon, single wallpaper engine, single polkit agent)
return function(power)
    local home = os.getenv("HOME") or ""
    local scripts = (os.getenv("XDG_CONFIG_HOME") or (home .. "/.config")) .. "/hypr/scripts"

    hl.on("hyprland.start", function()
        -- Authentication agent (systemd user unit already installed)
        hl.exec_cmd("systemctl --user start hyprpolkitagent")

        -- Core Wayland desktop daemons
        hl.exec_cmd("awww-daemon")
        hl.exec_cmd("waybar")
        hl.exec_cmd("swaync")
        hl.exec_cmd("hypridle")

        -- Clipboard history watchers (text + image)
        hl.exec_cmd("wl-paste --type text --watch cliphist store")
        hl.exec_cmd("wl-paste --type image --watch cliphist store")

        -- Restore last wallpaper & Matugen theme without blocking startup
        hl.exec_cmd(scripts .. "/wallpaper-restore.sh")

        -- Start battery threshold monitor (20% / 10% / 5%)
        hl.exec_cmd(scripts .. "/battery-watch.sh")
    end)
end
