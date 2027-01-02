{ lib, primary, secondary, picture, ... }:
{
        bar = {
          bottom.enabled = false;
          default = {
            end = [ "privacy" "tray" "notifications" ];
            monitor = lib.optionalAttrs (primary != "") {
              ${primary} = {
                match = primary;
                center = [ "media" ];
                concave_edge_corners = false;
                end = [ "tray" "privacy" "network" "volume" "battery" "clock" "notifications" ];
                margin_edge = 5; margin_ends = 5; padding = 16; radius = 68;
                start = [ "launcher_2" "workspaces" "audio_visualizer" "active_window" ];
                widget_spacing = 14;
                font.weight = 700;
                widget = {
                  audio_visualizer = { bands = 25; interactive = false; show_tooltip = false; show_when_idle = true; width = 160; };
                  clock.format = "%a %d %b · %I:%M %p";
                  launcher_2 = { anchor = true; background = true; custom_image = picture "nix-snowflake-white.svg"; show_tooltip = false; };
                  media.hide_when_no_media = true;
                  workspaces = { active_pill_size = 2.5; show_labels = false; };
                };
              };
            } // lib.optionalAttrs (secondary != "" && secondary != primary) {
              ${secondary} = { enabled = false; match = secondary; };
            };
          };
        };
}
