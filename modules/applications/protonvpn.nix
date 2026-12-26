{
  modules.nixos.protonvpn = { lib, host, pkgs, ... }: {
      # TODO: Remove once the pinned stock package's metadata check passes.
      # https://github.com/NixOS/nixpkgs/pull/607213
      environment.systemPackages = [ (pkgs.proton-vpn.overrideAttrs { dontCheckPythonMetadata = true; }) ];
      imports = lib.optional (host.persistence or false) {
        preservation.preserveAt."/persist".users.${host.username}.directories = [
          ".config/Proton/VPN"
        ];
      };
    };

  modules.darwin.protonvpn = {
    homebrew.casks = [ "protonvpn" ];
  };
}
