{
  outputs = {self, ...} @ args: let
    inputs = (import ./.tack) // {inherit self;};
  in
    inputs.flake-parts.lib.mkFlake
    {inherit inputs;}
    {
      imports = [
        inputs.home-manager.flakeModules.home-manager
        (inputs.import-tree ./modules)
      ];

      perSystem = {system, ...}: {
        _module.args.pkgs = import inputs.nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };
      };
    };
}
