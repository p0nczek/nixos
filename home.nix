{ pkgs, lib, inputs, ... }:

{
  imports = [
    inputs.noctalia.homeModules.default
  inputs.vicinae.homeManagerModules.default
  inputs.umbriel.homeModules.default
    ./modules/home/sync-configs.nix
    ./modules/home/noctalia.nix
    ./modules/home/vicinae.nix
    ./modules/home/desktop-extras.nix
    ./modules/home/packages.nix
    ./modules/home/umbriel.nix
    #./modules/home/ai-stack.nix
  ];
home.sessionVariables.SSL_CERT_FILE = "/etc/ssl/certs/ca-bundle.crt";
  home.stateVersion = "25.11";
}
