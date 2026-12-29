{
  inputs,
  pkgs,
  ...
}:

let
  system = pkgs.stdenv.hostPlatform.system;

  nixvimConfig = inputs.nixvim.lib.evalNixvim {
    inherit system;
    modules = [
      ./config
    ];
  };
in
{
  home-manager.sharedModules = [
    (_: {
      home.packages = [
        nixvimConfig.config.build.package
      ];
    })
  ];
}
