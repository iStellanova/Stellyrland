{
  pins.pollen = {
    type = "github";
    url = "https://github.com/noctalia-dev/pollen";
    follows.nixpkgs = "nixpkgs";
  };

  modules.nixos.luciole = { inputs, pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      file-roller
      evince
    ];

    services.gvfs.enable = true;

    xdg.portal.extraPortals = [ inputs.pollen.packages.${pkgs.stdenv.hostPlatform.system}.luciole ];
  };

  modules.homeManager.luciole = { inputs, host, lib, pkgs, ... }: {
    imports = [ inputs.pollen.homeModules.luciole ];

    programs.luciole.enable = true;

    home.file.".config/gtk-3.0/bookmarks" = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
      text = ''
        file://${host.homeDir}/Downloads
        file://${host.homeDir}/Pictures
        file://${host.homeDir}/Videos
        file://${host.homeDir}/Documents
        file://${host.homeDir}/Music
        file://${host.homeDir}/Projects
        file://${host.flakePath}
      '';
    };
  };
}
