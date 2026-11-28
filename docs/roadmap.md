# Roadmap

The only place that tracks progress. Items in "Next" are small and done in
order; later milestones stay coarse and get broken down when they become next.

Main resources:

- [vkguide.dev](https://vkguide.dev): modern Vulkan 1.3 (dynamic rendering,
  synchronization2), the path to follow.
- [vulkan-tutorial.com](https://vulkan-tutorial.com): the setup code vkguide
  skips with vk-bootstrap (C++ only, not usable from Odin).
- [3D Math Primer](https://gamemath.com) and the lighting chapters of
  [learnopengl.com](https://learnopengl.com) for the concepts behind the API.

## Done

- Dev environment: Nix flake, justfile, Odin hello world.
- README.

## Next

Milestone 1: **a triangle on screen**. Done when it draws, survives a window
resize, and shuts down with the validation layers silent.

1. [x] Vulkan tooling in the dev shell: Vulkan loader, validation layers,
   `vulkaninfo`, a shader compiler (`glslc` or `slangc`). Check with
   `vulkaninfo` that the GPU and the validation layer show up.
2. [ ] Open a window and run a main loop that exits on close
   (`vendor:sdl3` or `vendor:glfw`).
3. [ ] Create the Vulkan instance with validation layers and a debug
   messenger. Odin's `vendor:vulkan` doesn't link the loader: function
   pointers have to be loaded before the first call.
   _vulkan-tutorial: Instance, Validation layers._
4. [ ] Create the window surface.
   _vulkan-tutorial: Window surface._
5. [ ] Pick a physical device, create the logical device and get the
   graphics and present queues.
   _vulkan-tutorial: Physical devices and queue families, Logical device and
   queues._
6. [ ] Create the swapchain and its image views.
   _vulkan-tutorial: Swap chain, Image views._
7. [ ] Command pool, command buffer, and a frame loop that clears the screen
   to a color: acquire, record, submit, present, with fences and semaphores.
   _vkguide ch. 1 (sync2 image transitions, no render pass)._
8. [ ] Shaders: a vertex and a fragment shader compiled to SPIR-V by a
   `just` recipe, loaded as shader modules.
9. [ ] Graphics pipeline with dynamic rendering, and draw a triangle with
   the vertices hard-coded in the vertex shader.
   _vkguide ch. 3._
10. [ ] Two frames in flight.
11. [ ] Recreate the swapchain on window resize.
12. [ ] Clean shutdown: destroy everything in reverse order, no validation
    messages.

## Later

Rough order, to break down when each one becomes next.

- **Geometry and camera**: vertex and index buffers, GPU memory allocation,
  push constants and uniform buffers, model-view-projection matrices, depth
  buffer, a fly camera with mouse and keyboard, delta time.
- **Textures and models**: image loading (`vendor:stb`), samplers,
  mipmaps, descriptor sets, glTF loading (`vendor:cgltf`).
- **Lighting**: Blinn-Phong, normal maps, shadow maps.
- **Engine structure**: fixed-timestep game loop, input layer, asset
  handling, a debug UI.
- **Arena FPS basics**: a map format, collision, Quake-style player movement
  (strafe jumping), hitscan weapons.
- **Beyond**: audio, networking, bots.
