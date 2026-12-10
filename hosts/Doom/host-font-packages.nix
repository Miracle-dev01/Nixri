{ pkgs, ...}:

{
    fonts.packages = with pkgs; [
        noto-fonts
        carlito
        noto-fonts-color-emoji
        symbola
        noto-fonts-cjk-sans
        corefonts
    ];
}
