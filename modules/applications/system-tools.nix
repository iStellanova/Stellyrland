{
  # No Darwin stanza: these are Linux desktop utilities.
  modules.nixos.system-tools = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      gnome-disk-utility
      # TODO: Remove when the pinned stock package contains this fix and builds.
      # https://github.com/NixOS/nixpkgs/pull/607267
      (mission-center.overrideAttrs (old: {
        postPatch = builtins.replaceStrings
          [ "src/debug/build/native/nvtop-src" ]
          [ "src/debug/build/magpie-platform-linux/native/nvtop-src" ]
          old.postPatch;
      }))
      libnotify
    ];
  };
}
