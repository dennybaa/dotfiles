{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs =
    {
      self,
      nixpkgs,
      unstable,
    }:
    {
      packages.x86_64-linux =
        let
          pkgs = import nixpkgs {
            system = "x86_64-linux";
            config.allowUnfree = true;
          };

          latest = import unstable {
            system = "x86_64-linux";
            config.allowUnfree = true;
          };

          # Include bundles definitions
          bundle = import ../bundles.nix { inherit pkgs latest; };
        in
        {
          default = pkgs.buildEnv {
            name = "default";
            paths = bundle.bootstrap;
            pathsToLink = [
              "/bin"
              "/share"
            ];
            extraOutputsToInstall = [
              "out"
              "bin"
            ];
          };
        };
    };
}
