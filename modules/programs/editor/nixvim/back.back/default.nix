{
  inputs,
  pkgs,
  ...
}:

let
  system = pkgs.stdenv.hostPlatform.system;

  baseConfig = inputs.khanelivim.lib.mkNixvimConfig {
    inherit system;
    profile = "minimal";
  };

  customConfig = baseConfig.extendModules {
    modules = [
      ./config
    ];
  };
in
{
  home-manager.sharedModules = [
    (_: {
      home.packages = [
        customConfig.config.build.package
      ];
    })
  ];
}
