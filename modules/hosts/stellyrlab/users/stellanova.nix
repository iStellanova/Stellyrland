{ self, ... }:
{
  modules.nixos.stellyrlab.stellanova = {
    imports = [
      (self.factory.user "stellanova").nixos.stellanova
      self.modules.nixos.stellanova
    ];

    security.nix-secrets.secrets.stellacode = {
      recipients = [ "stellanova" "stellyrlab" ];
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

    security.nix-secrets.secrets.stellxie-github-auth = {
      recipients = [ "stellanova" "stellyrlab" ];
      owner = "stellanova";
      mode = "0600";
      trimTrailingNewline = false;
      path = "/run/secrets/stellxie-github-auth";
    };

    home-manager.users.stellanova = {
      programs.ssh.settings.stellyrlab = {
        HostName = "stellyrlab.tailb15b96.ts.net";
        User = "stellanova";
        IdentityFile = "/run/secrets/stellacode";
        IdentitiesOnly = "yes";
      };

      imports = with self.modules.homeManager; [
        base
        cmdline
        fastfetch
        git
        emacs
        openclaw
        catppuccin
        fleet-build
      ];
    };
  };
}
