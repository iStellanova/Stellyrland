{ config, lib, pkgs, ... }:
let
  format = pkgs.formats.toml { };
  settings = config.programs.umbriel.settings;
in
{
  # Home Manager has no Umbriel module yet. Keep only the settings interface
  # we use; the NixOS Pollen module installs the matching compositor.
  options.programs.umbriel.settings = lib.mkOption {
    type = format.type;
    default = { };
    description = "Umbriel configuration rendered as TOML.";
  };

  config.xdg.configFile."umbriel/config.toml".source = format.generate "umbriel-config.toml" settings;
}
