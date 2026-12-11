{ config, pkgs, lib, inputs, ... }:
let
  betterdiscord-asar = pkgs.fetchurl {
    url = "https://github.com/BetterDiscord/BetterDiscord/releases/latest/download/betterdiscord.asar";
    sha256 = "sha256-P5yaFYiBPdO07h9XMVfam5PbR0KG/QooYDsOP6/nFlU==";
  };

 discord-with-bd = pkgs.discord.override {
  unwrappedDiscord = pkgs.discord.unwrappedDiscord.overrideAttrs (old: {
    postInstall = (old.postInstall or "") + ''
      CORE="$out/opt/Discord/modules/discord_desktop_core"
      install -Dm444 ${betterdiscord-asar} "$out/opt/Discord/betterdiscord.asar"
      echo "require('$out/opt/Discord/betterdiscord.asar');" > "$CORE/index.js.new"
      cat "$CORE/index.js" >> "$CORE/index.js.new"
      mv "$CORE/index.js.new" "$CORE/index.js"
    '';
  });
};
in
{

    

  # Managed by the `nn` helper (updates label + git commit). Do not edit manually.
  system.nixos.label = "umbriel-fast-fertig_";
  
  environment.systemPackages = [ discord-with-bd ];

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
  

  system.stateVersion = "25.11";
}
