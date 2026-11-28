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
        default = pkgs.mkShell ({
          packages = with pkgs; [
            odin # compiler: `odin run`, `odin test`, `odin check`
            ols # LSP for editors, ships `odinfmt`
            just # task runner (justfile)
            vulkan-loader # libvulkan, loaded at runtime by the program
            vulkan-validation-layers # VK_LAYER_KHRONOS_validation
            vulkan-tools # `vulkaninfo`, `vkcube`
            shaderc # `glslc`: GLSL to SPIR-V
          ]
          ++ pkgs.lib.optionals pkgs.stdenv.hostPlatform.isLinux [ gdb ]
          ++ pkgs.lib.optionals pkgs.stdenv.hostPlatform.isDarwin [ lldb ];

          # the loader doesn't look in the Nix store for layers
          VK_LAYER_PATH = "${pkgs.vulkan-validation-layers}/share/vulkan/explicit_layer.d";
        } // pkgs.lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
          # vendor:vulkan doesn't link the loader, so libvulkan.so.1 must be findable at runtime
          LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath [ pkgs.vulkan-loader ];
        });
      });
    };
}
