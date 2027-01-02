{ modules.nixos.pollen-login = { inputs, lib, pkgs, ... }:
let
  pollen = inputs.pollen.packages.${pkgs.stdenv.hostPlatform.system};
  greeter = pollen.pollen-greeter.overrideAttrs (old: {
    mesonFlags = old.mesonFlags ++ [
      "-Dgreeter_init=systemd"
      "-Dgreeter_user=pollen-greeter"
      "-Dgreeter_service_dir=${placeholder "out"}/lib/systemd/system"
      "-Dgreeter_umbriel=${lib.getExe pollen.umbriel}"
    ];
  });
in
{
  environment.systemPackages = [ greeter ];
  systemd.packages = [ greeter ];
  environment.pathsToLink = [ "/share/wayland-sessions" ];
  services.dbus.packages = [ greeter ];
  security.polkit.enable = true;

  users.groups.pollen-greeter = { };
  users.users.pollen-greeter = {
    isSystemUser = true;
    group = "pollen-greeter";
    home = "/var/lib/pollen-greeter";
    createHome = true;
    homeMode = "0700";
  };

  # No password prompt for the dedicated greeter; retain account and session
  # checks, including pam_systemd, for a private runtime directory.
  security.pam.services.pollen-login-greeter = {
    rules.auth.pollen-permit = {
      order = 0;
      control = "sufficient";
      modulePath = "${pkgs.pam}/lib/security/pam_permit.so";
    };
    rules.account.pollen-greeter-account = {
      order = 0;
      control = "required";
      modulePath = "${pkgs.pam}/lib/security/pam_succeed_if.so";
      args = [ "user" "=" "pollen-greeter" ];
    };
    unixAuth = false;
    startSession = true;
  };
  security.pam.services.pollen-login.startSession = true;

  systemd.services.pollen-login = {
    wantedBy = [ "graphical.target" ];
    aliases = [ "display-manager.service" ];
    restartIfChanged = false;
  };
  systemd.services."autovt@tty1".enable = false;
  services.displayManager.enable = true;
}; }
