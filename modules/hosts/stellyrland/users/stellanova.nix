{ self, lib, ... }: {
  modules.nixos.stellyrland.stellanova = {
    imports = [
      (self.factory.user "stellanova").nixos.stellanova
      self.modules.nixos.stellanova
    ];
    security.nix-secrets.secrets.stellacode = {
      recipients = [ "stellanova" "stellyrland" ];
      owner = "stellanova";
      mode = "0600";
      trimTrailingNewline = false;
      path = "/run/secrets/stellacode";
    };

    security.nix-secrets.secrets.github-token = {
      path = "/run/secrets/github-token";
      owner = "stellanova";
      mode = "0400";
      recipients = [ "stellanova" "stellyrlab" "stellyrland" "stellyrtop" ];
    };
    home-manager.users.stellanova = {
      programs.ssh.settings.stellyrlab = {
        HostName = lib.mkForce "172.31.255.1";
        User = "stellanova";
        IdentityFile = "/run/secrets/stellacode";
        IdentitiesOnly = "yes";
      };
      zenBrowser.personalize = true;
      # Installed desktop files; MIME types are defined in modules/system/mime.nix.
      mimeDefaultApps = {
        browser = [ "zen-beta.desktop" ];
        pdfViewer = [ "org.gnome.Evince.desktop" ];
        fileManager = [ "dev.noctalia.luciole.desktop" ];
        imageViewer = [ "imv.desktop" ];
        musicPlayer = [ "mpv.desktop" ];
        videoPlayer = [ "mpv.desktop" ];
        discord = [ "discord.desktop" ];
      };
      catppuccin.gui = true;
      imports = with self.modules.homeManager; [
        basics
        fastfetch
        cursor

        # Local Pollen and Umbriel desktop customizations
        pollen
        umbriel

        # Umbriel Desktop
        easyeffects
        openrgb
        catppuccin

        # Dev / CLI Tools
        git
        emacs

        # Desktop Applications
        zen-browser
        luciole

        # AV / Media
        cava
        media
        background-sounds

        # Productivity
        cloud-storage

      ];
    };
  };
}
