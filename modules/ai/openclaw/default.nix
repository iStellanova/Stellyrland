_: {
  pins.nix-openclaw = {
    url = "https://github.com/openclaw/nix-openclaw";
    ref = "v2026.12.3";
  };
  pins.mattpocock-skills = {
    url = "https://github.com/mattpocock/skills";
    rev = "49dd158";
    flake = false;
  };
  pins.ponytail = {
    url = "https://github.com/DietrichGebert/ponytail";
    flake = false;
  };

  modules.homeManager.openclaw = { inputs, pkgs, ... }: {
    imports = [ inputs.nix-openclaw.homeManagerModules.openclaw ];

    programs.openclaw = {
      instances.default = {
        package = inputs.nix-openclaw.packages.${pkgs.stdenv.hostPlatform.system}.openclaw-gateway;
        logPath = "/home/stellanova/.openclaw/gateway.log";
      };
      bundledPlugins.goplaces.enable = false;
      config = {
        plugins = {
          load.paths = [ "${inputs.nix-openclaw.packages.${pkgs.stdenv.hostPlatform.system}.openclaw-runtime-plugin-parallel}" ];
          entries.parallel.enabled = true;
        };
        agents.defaults = {
          model.primary = "openai/gpt-6-luna";
          userTimezone = "America/Indiana/Indianapolis";
        };
        agents.entries.main.newSessionPermissionMode = "guarded";
        memory.search.provider = "none";
        mcp.servers.nixos = {
          command = "${pkgs.mcp-nixos}/bin/mcp-nixos";
          supportsParallelToolCalls = true;
        };
        skills.load.extraDirs = [
          "${inputs.mattpocock-skills}/skills/engineering"
          "${inputs.mattpocock-skills}/skills/productivity"
          "${inputs.ponytail}/skills"
        ];
        gateway = {
          mode = "local";
          bind = "loopback";
          tailscale.mode = "serve";
          controlUi.allowedOrigins = [ "https://stellyrlab.tailb15b96.ts.net" "http://127.0.0.1:18789" "http://localhost:18789" ];
          auth = {
            mode = "token";
            allowTailscale = false;
            token = { source = "file"; provider = "gateway"; id = "value"; };
          };
        };
        secrets.providers.gateway = {
          source = "file";
          mode = "singleValue";
          path = "/home/stellanova/.openclaw/gateway-token";
        };
        tools = {
          profile = "full";
          web.search.provider = "parallel-free";
          deny = [ "group:nodes" ];
          fs.workspaceOnly = true;
          elevated.enabled = false;
          exec = {
            host = "gateway";
            security = "full";
            ask = "always";
            applyPatch.workspaceOnly = true;
          };
        };
      };
    };
    programs.ssh.settings."github-stellxie" = {
      HostName = "github.com";
      User = "git";
      IdentityFile = "/run/secrets/stellxie-github-auth";
      IdentitiesOnly = "yes";
    };
    systemd.user.services.openclaw-gateway = {
      Install.WantedBy = [ "default.target" ];
      Service = {
        UMask = "0077";
        Environment = [ "OPENCLAW_DISABLE_CRON_HOST_EXECUTION=1" ];
      };
    };
  };
}
