# Opt-in Home Manager customization; the base Umbriel module supplies the program.
{
  modules.homeManager.umbriel = {
    imports = [
      ./_animations.nix
      ./_config.nix
      ./_env.nix
      ./_autostart.nix
      ./_binds.nix
      ./_rules.nix
    ];
  };
}
