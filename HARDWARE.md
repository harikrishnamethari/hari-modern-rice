# Hardware Reference (Sanitized)

**System:** Dell Inspiron 15 3520  
**OS:** Arch Linux x86_64 (Kernel `7.3.7-arch1-1`, UEFI/GPT, Btrfs with `zstd:3` compression)

---

## Compute & Memory
- **CPU:** 12th Gen Intel Core i5-1235U (Alder Lake, 2P + 8E cores, 12 threads, up to 4.40 GHz)
- **GPU:** Intel Alder Lake-UP3 GT2 UHD Graphics (kernel driver: `i915`, VA-API: `LIBVA_DRIVER_NAME=iHD`)
- **RAM:** 8 GiB physical (`7.44 GiB` usable), swap disabled

## Display
- **Connector:** `eDP-1` (Panel: `BOE 0x0A8A`, `340x190 mm`, sRGB, XRGB8888, HDR unsupported)
- **Native Resolution:** `1920x1080`
- **Refresh Rates:** `120.00 Hz` (Aesthetic profile) / `60.01 Hz` (Battery profile)
- **Scale:** `1.5x` default (`1280x720` logical viewport); `1.0x` and `1.25x` selectable via Quick Settings
- **External Monitors:** Automatic fallback (`output = ""`, `mode = "preferred"`, `position = "auto"`, `scale = "auto"`)

## Input Devices
- **Keyboard:** `at-translated-set-2-keyboard` (English US layout, Dell WMI hotkeys, Intel HID events)
- **Touchpad:** `ven_04f3:00-04f3:3259-touchpad` (natural scroll, tap-to-click, disable-while-typing, adaptive acceleration, 3-finger horizontal workspace swipe)
- **Switches:** `Lid Switch`

## Backlight & LEDs (`brightnessctl`)
- **Display Backlight:** `intel_backlight` (max `96000`)
- **Keyboard Backlight:** `dell::kbd_backlight` (max `2`; levels `0`, `1`, `2`)

## Audio & Camera (`pipewire` + `wireplumber` + `wpctl`)
- **Audio:** PipeWire `1.6.12` + WirePlumber (`@DEFAULT_AUDIO_SINK@`, `@DEFAULT_AUDIO_SOURCE@`)
- **Webcam:** Integrated FHD Webcam (V4L2)

## Networking & Power
- **Networking:** `NetworkManager` (`wlp0s20f3` Wi-Fi, dynamic interface detection via `nmcli`/`nmtui`)
- **Battery:** `DELL 927N526` (dynamically discovered via `/sys/class/power_supply/BAT*` and `upower`)
