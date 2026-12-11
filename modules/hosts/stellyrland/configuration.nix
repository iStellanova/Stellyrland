{ inputs, self, ... }: {
  hosts.stellyrland = {
    class = "nixos";
    username = "stellanova";
    homeDir = "/home/stellanova";
    persistence = true;
    flakePath = "/home/stellanova/Projects/stellyrland";
    dataPath = inputs.my-assets;
    passwordSecret = "stellapsswd";
    gitName = "stellanova";
    userEmail = "iStellanova@users.noreply.github.com";
    gitSshKey = "/run/secrets/stellacode";

    graphics = "amd";
    monitorPriority = [ "DP-2" "DP-3" ];
    features.hdr = true;
  };

  modules.nixos.stellyrland.host = {
    system.stateVersion = "25.11";
    imports = with self.modules.nixos; [
      # Base
      base
      cmdline

      # Desktop-Adjacent
      services-base
      system-tools
      maintenance
      xdg

      # Desktop
      easyeffects
      fonts
      umbriel
      noctalia-greeter
      noctalia
      pipewire
      pipewire-lowlatency
      catppuccin
      openrgb
      luciole
      
      # Boot & Hardware & Storage
      lanzaboote
      bootvine
      cachyos-kernel
      preservation

      # Gaming
      prism
      r2modman
      gamescope
      steam
      vr

      # Media
      media-editing
      obs
      media
      sonora
      soulseek
      gsr
      picard

      # Desktop Applications
      luciole
      zen-browser
      roblox

      # Productivity
      email
      protonvpn
      psswdmgr

      # Communication
      discord

      # Persistence companions for Home Manager applications
      hermes-desktop

      # Host Specific Config
      stellyrland-host
      self.modules.nixos.stellyrland.stellanova
    ];
  };
}
