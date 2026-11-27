{
  description = "arengine: Odin development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "aarch64-darwin" ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          packages = with pkgs; [
            odin # compiler: `odin run`, `odin test`, `odin check`
            ols # LSP for editors, ships `odinfmt`
            just # task runner (justfile)
          ]
          ++ pkgs.lib.optionals pkgs.stdenv.hostPlatform.isLinux [ gdb ]
          ++ pkgs.lib.optionals pkgs.stdenv.hostPlatform.isDarwin [ lldb ];
        };
      });
    };
}
