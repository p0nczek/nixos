{ pkgs, inputs, ... }:
{
  imports = [
    inputs.umbriel.nixosModules.default
    inputs.luciole.nixosModules.default
  ];

  nixpkgs.overlays = [
    inputs.millennium.overlays.default
    (final: prev: {
      quickshell = prev.quickshell.override { withHyprland = false; };
    })
  ];

  programs.steam = {
    enable = true;
    extraCompatPackages = with pkgs; [ proton-ge-bin ];
    package = pkgs.millennium-steam;
    gamescopeSession.enable = true;
  };

  programs.obs-studio = {
    enable = true;
    enableVirtualCamera = true;
    plugins = [ pkgs.obs-studio-plugins.droidcam-obs ];
  };

  security.wrappers.gsr-kms-server = {
    source = "${pkgs.gpu-screen-recorder}/bin/gsr-kms-server";
    capabilities = "cap_sys_admin+ep";
    owner = "root";
    group = "root";
  };

  programs.nixos-cli.enable = true;

  programs.luciole.enable = true;
  services.gvfs.enable = true;
  
  services.sunshine = {
  enable = true;
  autoStart = true;
  capSysAdmin = true;
  openFirewall = true;
};
services.sunshine.settings = {
  csrf_allowed_origins = "https://192.168.1.111:47990,https://localhost:47990";
};
}