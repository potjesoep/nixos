{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; with kdePackages; [
    bitwarden-cli
    bitwarden-desktop
    maliit-keyboard
    monero-gui
    # device utils
    arduino-ide
    nitrokey-app2
    qmapshack
    qmk
    rockbox-utility
    smartmontools
    solaar
    vial
    (callPackage ../pkgs/annepro2-tools {})
    # overclocking
    corectrl
    cpu-x
    furmark
    memtest_vulkan
    mprime
    occt
    (callPackage ../pkgs/memtimings {})
    # 3d printing
    blender
    freecad-qt6
    openscad
    prusa-slicer
    # files
    filelight
    filezilla
    gearlever
    gparted
    kate
    kdiskmark
    kgpg
    libreoffice-qt
    okteta
    # programming
    jetbrains.idea
  ];

  # Add nitrokey udev rules and GPG support
  hardware.nitrokey.enable = true;
  programs = {
    ssh.startAgent = false;
    gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };
  };

  # Enable kde partition manager
  programs.partition-manager.enable = true;

  # Openrgb service for RGB control
  services.hardware.openrgb = {
    enable = true;
    motherboard = "amd";
  };
}
