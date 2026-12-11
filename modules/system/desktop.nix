
{ pkgs, inputs, ... }:
{

  #programs.umbriel.enable = true;
  #programs.xwayland.enable = true;

  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd start-umbriel";
        user = "greeter";
      };
      initial_session = {
        command = "start-umbriel";
        user = "shin";
      };
    };
  };

  environment.sessionVariables = {
    WLR_NO_HARDWARE_CURSORS = "1";
    NIXOS_OZONE_WL = "1";
    MOZ_ENABLE_WAYLAND = "1";
  };

  i18n.inputMethod = {
    enable = true;
    type = "ibus";
    ibus.engines = with pkgs.ibus-engines; [ uniemoji ];
  };

  security.pam.services.greetd.enableGnomeKeyring = true;

  services.gnome.evolution-data-server.enable = true;
  services.printing.enable = true;
  programs.nix-ld.enable = true;
}
