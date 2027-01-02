{ lib, ... }:
let
  once = action: { inherit action; repeat = false; };
  workspaceBinds = lib.listToAttrs (
    lib.concatMap (n: [
      {
        name = "Mod+" + toString n;
        value = once ("workspace-switch --index " + toString n);
      }
      {
        name = "Mod+Shift+" + toString n;
        value = once ("window-move-to-workspace --index " + toString n);
      }
    ]) (lib.range 1 7)
  );
in
{
  programs.umbriel.settings.keybinds = {
    "Mod+Q" = once "spawn kitty";
    "Mod+E" = once "spawn luciole";
    "Mod+B" = once "spawn zen-beta";
    "Mod+Shift+L" = once "session-lock";
    "Mod+C" = once "window-close";
    "Alt+F4" = once "window-close";
    "Mod+Z" = once "window-toggle-floating";
    "Mod+P" = once "window-toggle-maximize";
    "Alt+Return" = once "window-toggle-fullscreen";
    "Mod+G" = once "window-toggle-pinned";
    "Mod+A" = "window-focus-left";
    "Mod+D" = "window-focus-right";
    "Mod+H" = "window-focus-left";
    "Mod+L" = "window-focus-right";
    "Mod+K" = "window-focus-up";
    "Mod+J" = "window-focus-down";
    "Mod+Ctrl+Left" = "window-focus-left";
    "Mod+Ctrl+Right" = "window-focus-right";
    "Mod+Ctrl+Up" = "window-focus-up";
    "Mod+Ctrl+Down" = "window-focus-down";
    "Mod+Shift+S" = once "window-move-to-scratchpad";
    "Mod+Shift+Space" = once "scratchpad-toggle";
    "Mod+Shift+W" = once "window-restore-from-scratchpad";
    "Mod+Alt+R" = once "spawn pollen-session --restart-desktop";
    "Mod+Shift+Tab" = once "spawn pollen-msg panel-toggle wallpaper";
    "Mod+Shift+X" = once "spawn pollen-msg panel-toggle session";
    "Print" = once "spawn pollen-msg screenshot-region";
    "Shift+Print" = once "spawn pollen-msg screenshot-output";
    "Mod+Shift+R" = once "spawn pkill -SIGUSR1 gpu-screen-rec";
    "Mod" = "overview-toggle";
    "Mod+Space" = once "workspace-set-layout toggle";
    "Mod+Left" = "workspace-previous";
    "Mod+Right" = "workspace-next";
    "Mod+W" = "workspace-previous";
    "Mod+S" = "workspace-next";
    "Mod+BracketLeft" = "workspace-previous";
    "Mod+BracketRight" = "workspace-next";
    "Mod+Up" = once "output-focus-up";
    "Mod+WheelUp" = "window-focus-left";
    "Mod+WheelDown" = "window-focus-right";
    "Mod+Shift+WheelUp" = "column-move-left";
    "Mod+Shift+WheelDown" = "column-move-right";
    "Mod+Alt+Right" = "window-modify-primary-extent 0.05";
    "Mod+Alt+Left" = "window-modify-primary-extent -0.05";
    "Mod+MouseMiddle" = once "overview-toggle";
  } // workspaceBinds;
}
