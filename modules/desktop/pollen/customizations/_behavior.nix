{ host, lib, ... }:
let
  monitors = host.monitorPriority or [ ];
  primary = if monitors == [ ] then "" else builtins.head monitors;
in
{
  programs.pollen.settings = {
        brightness.sync_all_monitors = true;
        control_center.home_right = [ "profile" "spacer" "tile:wifi" "tile:bluetooth" "tile:notification" "tile:nightlight" "tile:clipboard" "tile:caffeine" "tile:recorder" "tile:replay" "volume" "spacer" "system" ];
        idle.behavior = {
          lock = { enabled = true; timeout = 900; };
          screen-off = { enabled = true; timeout = 3600; };
        };
        location.auto_locate = true;
        notification = { background_opacity = 0.9; } // lib.optionalAttrs (primary != "") { monitors = [ primary ]; };
        osd.kinds.media = false;
        weather.unit = "imperial";
        widget = { audio_visualizer.type = "audio_visualizer"; launcher_2.type = "launcher"; media.type = "media"; };
  };
}
