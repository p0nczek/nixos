{ ... }:
{
  programs.umbriel = {
    enable = true;
    settings = {
      general.mod_key = "Ctrl";
      keybinds = {
        "Ctrl+Y" = "spawn kitty";
        "Alt+Y" = "spawn kitty";
      };
    };
  };
}