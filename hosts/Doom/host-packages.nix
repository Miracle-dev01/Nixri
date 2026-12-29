{
  pkgs,
  inputs,
  lib,
  ...
}:

let
  system = pkgs.stdenv.hostPlatform.system;

  unstable = import inputs.nixpkgs-unstable {
    inherit system;
  };

in
{
  environment.systemPackages = with pkgs; [
    libGL

    # Productivity & Development
    obsidian
    github-desktop
    vscode
    godot
    tree-sitter
    mousepad

    # Gaming & Game Management
    ludusavi
    pokego
    mgba

    # Networking & File Sharing
    proton-vpn
    localsend
    transmission_4-qt

    # File Management & Utilities
    flatpak
    thunar
    bat
    bluetuith
    usbutils
    gvfs
    glib

    # Graphics & Image Processing
    inkscape
    exiftool
    kdePackages.gwenview
    gdk-pixbuf
    libwebp
    kdePackages.kimageformats
    imagemagick
    python3Packages.img2pdf
    snapshot
    ueberzugpp

    # Audio & Video
    yt-dlp
    ffmpeg

    # Mobile Device Support
    libimobiledevice
    ifuse
    android-file-transfer

    # Printer Support
    hplipWithPlugin

    # Terminal
    alacritty
    cmatrix

    # Additional Applications
    inputs.sda-qt6.packages.${system}.default
    unstable.iloader

    # DwarFS 0.15.6
    # dwarfs

    # Zen Browser
    # inputs.zen-browser.packages.${system}.default

    # RetroArch - All-in-one emulator frontend
    (retroarch.withCores (
      cores: with cores; [
        citra
        dolphin
        # fbneo
        flycast
        genesis-plus-gx
        melondsds
        melonds
        mgba
        mupen64plus
        pcsx2
        ppsspp
        picodrive
        prosystem
        sameboy
        snes9x
        swanstation
      ]
    ))
  ];
}
