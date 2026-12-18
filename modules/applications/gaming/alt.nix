{ ... }: {
  modules.nixos.alt = { lib, host, pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      umu-launcher
      winetricks
    ];

    # Larp uses these XDG locations for saves/logs/prefix, caches, and its
    # per-user environment config. umu stores its downloaded runtime here.
    imports = lib.optional (host.persistence or false) {
      preservation.preserveAt."/persist".users.${host.username}.directories = [
        ".local/share/larp"
        ".cache/larp"
        ".config/larp"
        ".local/share/umu"
      ];
    };
  };
}
