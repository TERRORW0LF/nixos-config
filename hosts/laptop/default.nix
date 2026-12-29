{ pkgs, ... }:
{
  imports = [ ./hardware-configuration.nix ];

  # Bootloader.
  boot.loader.grub.enable = false;
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.supportedFilesystems = [ "ntfs" ];

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    neovide
    (callPackage ../../modules/vscode.nix { })
    haruna
    kdePackages.kcalc
    vesktop
    osu-lazer-bin
    kdePackages.kmines
    audacity
    losslesscut-bin
    libreoffice-qt
    xournalpp
    krita
    freecad
    pkgsRocm.blender
    orca-slicer
    simple-scan
    hunspell
    hunspellDicts.en_US
    hunspellDicts.de_DE
    nixpkgs-review
    clinfo
  ];

  age.identityPaths = [ "/home/finnb/.ssh/laptop" ];

  systemd.user.services.asound-restore = {
    enable = true;
    after = [ "sound.target" ];
    wantedBy = [ "graphical-session.target" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${pkgs.lib.getExe' pkgs.alsa-utils "alsactl"} --file ${pkgs.static-configs}/alsa/asound.state restore";
    };
  };

  # Regularly optimise system
  nix.optimise.automatic = true;
  nix.gc = {
    automatic = true;
    dates = "weekly";
  };

  system.stateVersion = "25.05"; # Did you read the comment?
}
