{ lib, monitors, picture, wallpaper, ... }:
{
        shell = {
          avatar_path = picture "avatar.png";
          icon_theme = "Colloid-Catppuccin-Dark";
          settings_always_expanded = true;
          time_format = "%I:%M %p";
          font = { family = "JetBrainsMono Nerd Font"; monospace = "JetBrainsMono Nerd Font Mono"; };
          material.background_opacity = 0.5;
          screen_corners.enabled = true;
          screenshot.directory = picture "Screenshots";
        };
        theme = {
          community_palette = "Catppuccin Macchiato Sapphire";
          source = "community";
          wallpaper_scheme = "m3-tonal-spot";
          templates = {
            builtin_ids = [ "qt" "gtk" "luciole" ];
            community_ids = [ "sonora" "fzf" "bat" "btop" "cava" "kitty" "prismlauncher" ];
            reload_approvals = [
              ''btop:{"btop":{"process":"btop","signal":"SIGUSR2"}}''
              ''kitty:{"kitty":{"process":"kitty","signal":"SIGUSR1"}}''
            ];
          };
        };
        wallpaper = {
          default.path = wallpaper;
          last.path = wallpaper;
          monitors = lib.genAttrs (lib.unique (lib.filter (x: x != "") monitors)) (_: { path = wallpaper; });
        };
}
