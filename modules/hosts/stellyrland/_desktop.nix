{ host, ... }:
{
  desktop.gaming.hdr.enable = host.features.hdr;

  home-manager.users.${host.username}.programs.umbriel.settings.output = {
    "DP-2" = {
      mode = "3440x1440@175";
      position = [
        1440
        541
      ];
      scale = 1;
      hdr = "on";
      bit_depth = 10;
      color_profile = "edid";
      sdr_white = 203;
      workspaces = 7;
    };
    "DP-3" = {
      mode = "2560x1440@100";
      position = [
        0
        0
      ];
      scale = 1;
      hdr = "on";
      bit_depth = 10;
      color_profile = "edid";
      transform = "90";
      workspaces = 7;
    };
  };
}
