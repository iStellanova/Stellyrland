{
  programs.umbriel.settings.general.autostart = [
    "wpctl set-volume @DEFAULT_AUDIO_SOURCE@ 1.0"
    "udiskie -a -s --file-manager luciole"
    "sleep 3 && pollen-msg replay-start"
    "sleep 3 && protonvpn-app --start-minimized"
  ];
}
