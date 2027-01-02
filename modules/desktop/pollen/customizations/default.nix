{ ... }: {
  modules.nixos.pollen-customizations = { config, host, lib, pkgs, ... }:
    let
      monitors = host.monitorPriority or [ ];
      primary = if monitors == [ ] then "" else builtins.head monitors;
      secondary = if lib.length monitors < 2 then "" else builtins.elemAt monitors 1;
      picture = name: "${host.homeDir}/Pictures/${name}";
      wallpaper = picture "wallpaper.png";
      settings = lib.mergeAttrsList (map (file:
        import file { inherit lib monitors primary secondary picture wallpaper; }
      ) [ ./_bar.nix ./_behavior.nix ./_appearance.nix ]);
    in lib.mkIf config.pollen.custom {
      home-manager.users.${host.username}.xdg.configFile."pollen/config.toml".source =
        (pkgs.formats.toml { }).generate "pollen-config.toml" settings;
    };
}
