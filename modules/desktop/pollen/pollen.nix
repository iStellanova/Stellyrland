{ self, ... }: {
  pins.pollen = {
    type = "github";
    url = "https://github.com/noctalia-dev/pollen";
    follows.nixpkgs = "nixpkgs";
  };

  modules.nixos.pollen = { inputs, host, lib, pkgs, ... }:
    let
      pollen = inputs.pollen.packages.${pkgs.stdenv.hostPlatform.system};
    in {
      imports = [ inputs.pollen.nixosModules.pollen-login ];

      services.displayManager.pollen-login.enable = true;

      programs.umbriel = {
        enable = true;
        package = pollen.umbriel;
        portalPackage = pollen.xdg-desktop-portal-umbriel;
      };

      environment.systemPackages = [
        pollen.pollen-session
        pollen.pollen-desktop
        pollen.pollen-settings
        # Pollen's screen-replay feature uses GPU Screen Recorder as its backend.
        pkgs.gpu-screen-recorder
        pkgs.wl-clipboard
        pkgs.udiskie
      ];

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
        xdgOpenUsePortal = true;
        extraPortals = [ pollen.pollen-desktop pkgs.xdg-desktop-portal-gtk ];
        config.umbriel.default = [ "umbriel" "gtk" ];
      };

      home-manager.users.${host.username} = {
        imports = [ inputs.pollen.homeModules.pollen inputs.pollen.homeModules.umbriel ];
        programs.pollen = {
          enable = true;
          package = null;
        };
        programs.umbriel = {
          enable = true;
          package = null;
          # User settings replace the desktop profile unless it is included.
          settings.include.files = [ "${pollen.pollen-session}/share/pollen-session/umbriel.toml" ];
        };
      };
    };
}
