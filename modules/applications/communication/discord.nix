{
  modules.nixos.discord = { host, lib, pkgs, ... }: {
    environment.systemPackages = [ pkgs.discord ];

    imports = lib.optional (host.persistence or false) {
      preservation.preserveAt."/persist".users.${host.username}.directories = [
        ".config/discord"
      ];
    };
  };

  modules.darwin.discord = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.discord ];
  };
}
