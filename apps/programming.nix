{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # programming
    android-tools
    devenv
    dos2unix
    ghostscript
    git-lfs
    grc
    guile
    intellij-idea
    python3
    (pkgs.zulu25.override {
      enableJavaFX = true;
    })
  ];

  # reverse engineering is sorta like programming
  programs.ghidra.enable = true;
}
