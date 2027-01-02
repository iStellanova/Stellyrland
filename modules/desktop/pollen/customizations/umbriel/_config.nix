{ lib, host, ... }:
{
  programs.umbriel.settings = {
    general = { show_cheatsheet = false; }
      // lib.optionalAttrs ((host.monitorPriority or [ ]) != [ ]) {
        lock_output = builtins.head host.monitorPriority;
      };
    workspaces.back_and_forth = true;
    appearance = {
      corner_radius = 12;
      drag_opacity = 1.0;
      title_bar = { mode = "off"; button_position = "left"; };
      blur = {
        optimized = false;
        radius = 12;
        passes = 3;
        noise = 0.0;
        contrast = 1.25;
        saturation = 1.0;
      };
      shadow = {
        offset_x = 0;
        offset_y = 0;
      };
    };

    layout = {
      mode = "scrolling";
      scrolling = {
        default_extent_fraction = 0.5;
        center_underfull_strip = false;
      };
    };

    input = {
      middle_click_paste = false;
      touch.enabled = false;
      touchpad.enabled = false;
      keyboard = {
        layout = "us";
        numlock_toggle = true;
      };
      mouse = { accel_profile = "flat"; };
      cursor = {
        theme = "Bibata-Modern-Ice";
        size = 16;
      };
      focus.follows_mouse = "sloppy";
    };

  };
}
