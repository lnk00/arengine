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
      devShells = forAllSystems (pkgs:
        let
          platform = pkgs.stdenv.hostPlatform;
          os = if platform.isDarwin then "macos" else "linux";
          arch = if platform.isAarch64 then "aarch64" else "x86_64";

          # vendor:wgpu looks for wgpu-native inside its own folder, which is read-only
          # in the store: build a copy of the Odin root with the library added.
          # vendor/wgpu is copied for real, a symlinked file would resolve back to the
          # original folder and miss the library.
          odinRoot = pkgs.runCommand "odin-root-wgpu" { } ''
            cp -rs ${pkgs.odin}/share $out
            chmod u+w $out/vendor
            chmod -R u+w $out/vendor/wgpu
            rm -r $out/vendor/wgpu
            cp -r ${pkgs.odin}/share/vendor/wgpu $out/vendor/wgpu
            chmod -R u+w $out/vendor/wgpu
            lib=$out/vendor/wgpu/lib/wgpu-${os}-${arch}-release/lib
            mkdir -p $lib
            ln -s ${pkgs.wgpu-native}/lib/libwgpu_native${platform.extensions.sharedLibrary} $lib/
          '';
        in
        {
          default = pkgs.mkShell ({
            packages = with pkgs; [
              odin # compiler: `odin run`, `odin test`, `odin check`
              ols # LSP for editors, ships `odinfmt`
              just # task runner (justfile)
            ]
            ++ pkgs.lib.optionals platform.isLinux [
              gdb
              vulkan-tools # `vulkaninfo`: check the driver when wgpu finds no adapter
            ]
            ++ pkgs.lib.optionals platform.isDarwin [ lldb ];

            buildInputs = with pkgs; [
              sdl3 # vendor:sdl3 links `-lSDL3`: windows, input
            ];

            # the odin wrapper only sets ODIN_ROOT when it's unset
            ODIN_ROOT = odinRoot;
          } // pkgs.lib.optionalAttrs platform.isLinux {
            # wgpu-native loads libvulkan at runtime, nothing links it
            LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath [ pkgs.vulkan-loader ];
          });
        });
    };
}
