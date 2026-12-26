let
  zshOsPkg = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.zsh-completions ];
  };
in
{
  modules.nixos.zsh = zshOsPkg;
  modules.darwin.zsh = zshOsPkg;

  modules.homeManager.zsh = { pkgs, lib, host, ... }: let
      # TODO: Remove once the pinned gitstatus libgit2 fork builds with Darwin Clang.
      libgit2Patched = pkgs.gitstatus.romkatv_libgit2.overrideAttrs (old: {
        postPatch = (old.postPatch or "") + ''
          substituteInPlace src/config_file.c \
            --replace-fail '__atomic_store(&entry->payload, &entries, __ATOMIC_RELAXED)' \
                           '__atomic_store_n(&entry->payload, entries, __ATOMIC_RELAXED)'
        '';
      });
      gitstatusPatched = pkgs.gitstatus.overrideAttrs (old: {
        buildInputs = map (input:
          if input == pkgs.gitstatus.romkatv_libgit2 then libgit2Patched else input
        ) old.buildInputs;
      });
      powerlevel10k = if host.name == "stellyrtop" then
        pkgs.zsh-powerlevel10k.override { gitstatus = gitstatusPatched; }
      else pkgs.zsh-powerlevel10k;
    in {
      home.file.".p10k.zsh".text = import ./_p10k.nix { inherit lib; };

      programs.zsh = {
        enable = true;
        autosuggestion.enable = true;
        syntaxHighlighting.enable = true;
        historySubstringSearch = {
          enable = true;
          searchUpKey = [ "^[[A" "^P" ];
          searchDownKey = [ "^[[B" "^N" ];
        };

        oh-my-zsh = {
          enable = true;
          plugins = [ "git" "copyfile" "copybuffer" ];
        };

        initContent = lib.mkMerge [
          (lib.mkBefore ''
            if [[ -n "''${TERM:-}" && "''${TERM}" != "dumb" \
              && -r "''${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-''${(%):-%n}.zsh" ]]; then
              source "''${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-''${(%):-%n}.zsh"
            fi
          '')
          ''
            if [[ -n "''${TERM:-}" && "''${TERM}" != "dumb" \
              && -r ~/.p10k.zsh ]]; then
              source ~/.p10k.zsh
            fi

            if [[ "''${TERM:-}" == "dumb" ]]; then
              precmd_functions=()
              preexec_functions=()
              PROMPT='% '
              RPROMPT='''
            fi

            # Fix for fzf-tab and other completion-related plugins
            zstyle ':completion:*:descriptions' format '[%d]'
            zstyle ':completion:*' list-colors ''${(s.:.)LS_COLORS}

            ${lib.optionalString (host.class != "darwin") ''
              open() { xdg-open "$@" >/dev/null 2>&1 &; }
            ''}
          ''
        ];

        plugins = [
          {
            name = "powerlevel10k";
            src = powerlevel10k;
            file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
          }
          {
            name = "zsh-nix-shell";
            src = pkgs.zsh-nix-shell;
            file = "share/zsh-nix-shell/nix-shell.plugin.zsh";
          }
          {
            name = "nix-zsh-completions";
            src = pkgs.nix-zsh-completions;
            file = "share/zsh/plugins/nix-zsh-completions/nix-zsh-completions.plugin.zsh";
          }
          {
            name = "fzf-tab";
            src = pkgs.zsh-fzf-tab;
            file = "share/fzf-tab/fzf-tab.plugin.zsh";
          }
        ];
      };
    };
}
