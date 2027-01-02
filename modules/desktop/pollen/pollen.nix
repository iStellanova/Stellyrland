{ self, ... }: {
  pins.pollen = {
    type = "github";
    url = "https://github.com/noctalia-dev/pollen";
    follows.nixpkgs = "nixpkgs";
  };

  modules.nixos.pollen = { config, inputs, host, lib, pkgs, ... }:
    let
      pollen = inputs.pollen.packages.${pkgs.stdenv.hostPlatform.system};
      profileText = builtins.readFile "${inputs.pollen}/session/umbriel.toml";
      configHome = config.home-manager.users.${host.username}.xdg.configHome;
      umbrielProfile = pkgs.writeText "pollen-umbriel-profile.toml" (builtins.replaceStrings
        [ "$UMBRIEL_DEFAULT_CONFIG" "\${POLLEN_CONFIG_HOME}" ]
        [ "${pollen.umbriel}/share/umbriel/config.toml" configHome ] profileText);
    in
    {
      imports = [ self.modules.nixos.pollen-login self.modules.nixos.pollen-customizations ];
      options.pollen.custom = lib.mkEnableOption "personal Pollen desktop customizations";
      options.desktop.umbriel.outputs = lib.mkOption {
        type = lib.types.attrsOf (lib.types.attrsOf lib.types.anything);
        default = { };
        description = "Umbriel output configuration keyed by connector name.";
      };
      config = {
      programs.umbriel = {
        enable = true;
        package = pollen.umbriel;
        portalPackage = pollen.xdg-desktop-portal-umbriel;
      };

      environment.systemPackages = [ pollen.pollen-session pollen.pollen-desktop pollen.pollen-settings pkgs.wl-clipboard pkgs.udiskie ];
      # Old preservation mountpoints in the home rollback snapshot are root-owned.
      systemd.tmpfiles.rules = lib.optionals (host.persistence or false) (map
        (path: "d ${host.homeDir}/${path} 0755 ${host.username} users -")
        [ ".config/pollen" ".local/state/pollen" ".local/share/umbriel" ]);
      services.displayManager.sessionPackages = [ pollen.pollen-session ];
      systemd.packages = [ pollen.pollen-session ];
      xdg.portal.configPackages = [ pollen.pollen-session ];
      services.udisks2.enable = true;
      hardware.graphics.enable32Bit = true;
      services.xserver.videoDrivers = lib.mkDefault (
        if (host.graphics or "") == "amd" then [ "amdgpu" ]
        else if (host.graphics or "") == "nvidia" then [ "nvidia" ] else [ ]
      );
      xdg.portal = {
        enable = true;
        xdgOpenUsePortal = true;
        extraPortals = [ pollen.pollen-desktop pkgs.xdg-desktop-portal-gtk ];
        config.umbriel.default = [ "umbriel" "gtk" ];
      };
      home-manager.users.${host.username} = {
        imports = [ ./_umbriel-home.nix ] ++ lib.optional config.pollen.custom self.modules.homeManager.pollen-umbriel-customizations;
        programs.umbriel.settings = {
          output = config.desktop.umbriel.outputs;
        } // (if config.pollen.custom then {
          include.optional.files = [ "${configHome}/umbriel/pollen-theme.toml" ];
          keybinds = lib.filterAttrs (key: _: lib.hasPrefix "XF86" key)
            (builtins.fromTOML profileText).keybinds;
        } else {
          # A user config replaces Umbriel's desktop profile unless it includes it.
          include.files = [ "${umbrielProfile}" ];
        });
      };

      };
    };
}
