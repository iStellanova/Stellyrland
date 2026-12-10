{ inputs, ... }:
{
  pins.nixcord = {
    url = "https://github.com/4evy/nixcord";
    follows.nixpkgs = "nixpkgs";
  };

  modules.homeManager.discord = { pkgs, lib, ... }: {
    imports = [
      inputs.nixcord.homeModules.nixcord
    ];

    programs.nixcord = lib.mkIf pkgs.stdenv.hostPlatform.isLinux (
      import ./_config.nix
    );
  };

  modules.nixos.discord = { lib, host, ... }: {
    imports = lib.optional (host.persistence or false) {
      preservation.preserveAt."/persist".users.${host.username}.directories = [
        ".config/vesktop"
        ".local/share/discord-phoenix"
      ];
    };
  };

  modules.darwin.discord =
    { host, lib, pkgs, ... }:
    let
      # TODO: Remove this override and allow-jit.patch once Nixcord adds the
      # Sunbird-only JIT entitlement upstream.
      nixcordWithSunbirdJit = pkgs.buildPackages.applyPatches {
        name = "nixcord-with-sunbird-jit-entitlement";
        src = inputs.nixcord.outPath;
        patches = [ ./allow-jit.patch ];
      };
    in
    {
      imports = [ inputs.nixcord.darwinModules.default ];

      programs.nixcord = lib.recursiveUpdate (import ./_config.nix) {
        user = host.username;
        discord.phoenix.package = pkgs.callPackage "${nixcordWithSunbirdJit}/pkgs/discord/phoenix" {
          sunbird = null;
        };
      };
    };
}
