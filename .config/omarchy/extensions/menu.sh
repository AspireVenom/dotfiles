# User overrides for omarchy-menu (sourced at end of omarchy-menu)

# Copy of stock show_setup_menu plus an "Idle Lock" toggle entry.
# If omarchy updates its Setup menu, re-sync from: $(which omarchy-menu)
show_setup_menu() {
  local idle_state="On"
  omarchy-toggle-enabled idle-off && idle_state="Off"

  local options="  Audio\n  Wifi\n󰂯  Bluetooth\n󱐋  Power Profile\n  System Sleep\n󰍹  Monitors"
  [[ -f ~/.config/hypr/bindings.conf ]] && options="$options\n  Keybindings"
  [[ -f ~/.config/hypr/input.conf ]] && options="$options\n  Input"
  options="$options\n󱫖  Idle Lock: $idle_state\n  Defaults\n󰱔  DNS\n  Security\n  Config"

  case $(menu "Setup" "$options") in
  *Audio*) omarchy-launch-audio ;;
  *Wifi*) omarchy-launch-wifi ;;
  *Bluetooth*) omarchy-launch-bluetooth ;;
  *Power*) show_setup_power_menu ;;
  *System*) show_setup_system_menu ;;
  *Monitors*) open_in_editor ~/.config/hypr/monitors.conf ;;
  *Keybindings*) open_in_editor ~/.config/hypr/bindings.conf ;;
  *Input*) open_in_editor ~/.config/hypr/input.conf ;;
  *"Idle Lock"*) aspire-toggle-idle ;;
  *Defaults*) show_setup_default_menu ;;
  *DNS*) present_terminal omarchy-setup-dns ;;
  *Security*) show_setup_security_menu ;;
  *Config*) show_setup_config_menu ;;
  *) show_main_menu ;;
  esac
}

# Copies of stock show_update_menu / show_update_channel_menu with Omarchy and Channel routed through
# aspire-update-hold: both replace the Hyprland .conf setup (git pull to Omarchy 4.x; channel switch also
# overwrites /etc/pacman.conf). If omarchy updates its Update menu, re-sync from: $(which omarchy-menu)
show_update_menu() {
  case $(menu "Update" "  Omarchy\n󰔫  Channel\n  Config\n󰸌  Extra Themes\n  Process\n󰇅  Hardware\n  Firmware\n  Password\n  Timezone\n  Time") in
  *Omarchy*) aspire-update-hold launch ;;
  *Channel*) show_update_channel_menu ;;
  *Config*) show_update_config_menu ;;
  *Themes*) present_terminal omarchy-theme-update ;;
  *Process*) show_update_process_menu ;;
  *Hardware*) show_update_hardware_menu ;;
  *Firmware*) present_terminal omarchy-update-firmware ;;
  *Timezone*) present_terminal omarchy-tz-select ;;
  *Time*) present_terminal omarchy-update-time ;;
  *Password*) show_update_password_menu ;;
  *) show_main_menu ;;
  esac
}

show_update_channel_menu() {
  case $(menu "Update channel" "🟢 Stable\n🟡 RC\n🟠 Edge\n🔴 Dev") in
  *Stable*) aspire-update-hold launch "omarchy-channel-set stable" ;;
  *RC*) aspire-update-hold launch "omarchy-channel-set rc" ;;
  *Edge*) aspire-update-hold launch "omarchy-channel-set edge" ;;
  *Dev*) aspire-update-hold launch "omarchy-channel-set dev" ;;
  *) show_update_menu ;;
  esac
}
