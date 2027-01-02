{
  programs.umbriel.settings.animation = {
    windows_in = {
      curve = "easeout";
      style = "popin";
      scale = 0.6;
    };

    windows_out = {
      curve = "easeout";
      style = "popin";
    };

    windows_move = { curve = "snappy"; };

    workspaces = {
      curve = "snappy";
    };

    scratchpad = {
      curve = "easeout";
      dim = 0.2;
    };

    border = {
      curve = "easeout";
    };
  };
}
