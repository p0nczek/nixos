{ config, pkgs, lib, inputs, ... }:
{

    

  # Managed by the `nn` helper (updates label + git commit). Do not edit manually.
  system.nixos.label = "update_";
  

  imports = [
    ./hardware-configuration.nix
    ./modules/system/xkb.nix
    ./modules/system/boot.nix
    ./modules/system/networking.nix
    ./modules/system/locale.nix
    ./modules/system/nix-settings.nix
    ./modules/system/nvidia.nix
    ./modules/system/audio.nix
    ./modules/system/desktop.nix
    ./modules/system/flatpak.nix
    ./modules/system/steam-obs.nix
    ./modules/system/users.nix
    ./modules/system/packages.nix
    ./modules/system/qmk.nix
    ./modules/system/umbriel.nix
    #./modules/system/vm.nix

  ];


  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
  home-manager.backupFileExtension = "backup";
  
  # W configuration.nix
zramSwap = {
  enable = true;
  algorithm = "lz4";      # szybszy niż zstd, mniej CPU
  memoryPercent = 50;     # 8 GB skompresowanego swapu w RAM
  priority = 100;         # używaj ZRAM przed ewentualnym disk swap
};

# OOM killer w userspace — zabija proces ZANIM system zamrze
systemd.oomd = {
  enable = true;
  enableRootSlice = true;
  enableSystemSlice = true;
  enableUserSlices = true;
};

fileSystems."/".options = [ "noatime" "discard" ];
services.udisks2.enable = true;  
security.polkit.extraConfig = ''
  polkit.addRule(function(action, subject) {
    if ((action.id == "org.freedesktop.udisks2.filesystem-mount-system" ||
         action.id == "org.freedesktop.udisks2.filesystem-mount") &&
        subject.user == "shin") {
      return polkit.Result.YES;
    }
  });
'';

services.gvfs.enable = true;
services.udev.packages = [ pkgs.libmtp ];
  
hardware.uinput.enable = true;

  system.stateVersion = "25.11";
}
