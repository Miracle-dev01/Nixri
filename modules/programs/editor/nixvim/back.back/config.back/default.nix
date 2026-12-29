{ pkgs, ... }:

{
  imports = [
    ./keymaps.nix
    ./plugins
  ];

  performance.combinePlugins.standalonePlugins = [
    pkgs.vimPlugins.live-preview-nvim
  ];

  khanelivim.integrations.accountBacked.ai.enable = false;

}
