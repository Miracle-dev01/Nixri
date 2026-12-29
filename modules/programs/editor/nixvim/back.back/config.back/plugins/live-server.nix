{ pkgs, ... }:

{
  extraPlugins = [
    pkgs.vimPlugins.live-preview-nvim
  ];

  extraConfigLua = ''
    require("livepreview.config").set()
  '';
}
