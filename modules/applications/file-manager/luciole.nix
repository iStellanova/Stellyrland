{
  modules.nixos.luciole = { inputs, lib, pkgs, ... }: {
    nix.settings = {
      extra-substituters = [ "https://noctalia.cachix.org" ];
      extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
    };

    environment.systemPackages = with pkgs; [
      file-roller
      evince
    ];

    services.gvfs.enable = true;

    xdg.portal.extraPortals = [ inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default ];
  };

  modules.homeManager.luciole = { inputs, host, lib, pkgs, ... }: {
    imports = [ inputs.luciole.homeModules.default ];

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
