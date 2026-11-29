# Roadmap

The only place that tracks progress. Items in "Next" are small and done in
order; later milestones stay coarse and get broken down when they become next.

Graphics API: WebGPU through Odin's `vendor:wgpu` (bindings to wgpu-native),
native first, the browser build later. Chosen over raw Vulkan on 2026-11-29
as the first step of the learning path. What wgpu does for you (GPU memory
allocation, synchronization, frames in flight) is for a later Vulkan pass.

Main resources:

- [Odin's wgpu examples](https://github.com/odin-lang/examples/tree/master/wgpu):
  `glfw-triangle` is the reference setup, native and web. The package docs
  are in `vendor/wgpu/doc.odin` under `odin root`.
- [webgpufundamentals.org](https://webgpufundamentals.org): the concepts.
  The code is JavaScript, but the API is the same.
- [Learn Wgpu](https://sotrh.github.io/learn-wgpu/): the code is Rust, but
  it uses wgpu, the library behind `vendor:wgpu`, so it maps closely.
- The [WebGPU](https://www.w3.org/TR/webgpu/) and
  [WGSL](https://www.w3.org/TR/WGSL/) specs for the exact rules.
- [3D Math Primer](https://gamemath.com) and the lighting chapters of
  [learnopengl.com](https://learnopengl.com) for the concepts behind the API.

## Done

- Dev environment: Nix flake, justfile, Odin hello world.
- README.

## Next

Milestone 1: **a triangle on screen**. Done when it draws, survives a window
resize, and shuts down with wgpu's log silent.

1. [x] WebGPU tooling in the dev shell: the flake adds wgpu-native to a copy
   of Odin's root (`ODIN_ROOT`) and keeps the Vulkan loader, which wgpu uses
   on Linux. Checked with a test program that finds the GPU through the
   Vulkan backend.
2. [x] Pass `-define:WGPU_SHARED=true` to every `just` recipe that compiles,
   `check` included: nixpkgs only ships wgpu-native as a shared library.
   Checked with the recipes on a test program that uses `vendor:wgpu`. Until
   `main.odin` imports it, Odin warns that the define is unused.
3. [ ] Open a window and run a main loop that exits on close. Recommended:
   `vendor:sdl3`, because `sdl3glue` handles X11 and Wayland, while GLFW
   needs a special build for Wayland. SDL3 has to be added to the flake.
   Split the loop into `init`, `frame` and `shutdown` procedures: in the
   browser, the page calls `frame` and there is no loop of your own.
4. [ ] Create the instance, request the adapter, then the device. Both
   requests answer through callbacks (`proc "c"`, so they need a `context`);
   `InstanceProcessEvents` runs them. Set the uncaptured error callback in the
   device descriptor, and wgpu-native's log callback (`SetLogCallback`), so
   that validation errors get printed.
   _webgpufundamentals: Fundamentals. Learn Wgpu: The Surface._
5. [ ] Get the surface from the window (`sdl3glue.GetSurface`) and configure
   it: a format from `SurfaceGetCapabilities`, the `Fifo` present mode, the
   window size in pixels.
6. [ ] Frame loop that clears the screen to a color: get the current surface
   texture, create its view, encode a render pass that clears it, submit,
   present, release the objects of the frame.
7. [ ] Shaders: one WGSL file with the vertex and fragment entry points,
   embedded with `#load` (that also works in the browser) and turned into a
   shader module. wgpu compiles WGSL itself, so there is no shader build step.
8. [ ] Render pipeline, and draw a triangle with the vertices hard-coded in
   the vertex shader (`@builtin(vertex_index)`).
   _webgpufundamentals: Fundamentals. Learn Wgpu: The Pipeline._
9. [ ] Reconfigure the surface when the window is resized, and when the
   surface texture comes back `Outdated` or `Lost`. Skip frames while the
   window is minimized (size 0).
10. [ ] Clean shutdown: release everything in reverse order, no errors or
    warnings in wgpu's log.

## Later

Rough order, to break down when each one becomes next.

- **Geometry and camera**: vertex and index buffers, uniform buffers and
  bind groups, model-view-projection matrices, depth texture, a fly camera
  with mouse and keyboard, delta time.
- **Browser build**: `-target:js_wasm32`, Odin's JS runtime and `wgpu.js`,
  an HTML page with a canvas, a `just` recipe that builds and serves it. The
  window and input code splits into a native part (SDL3) and a browser part.
  Native-only extras, like wgpu-native's log callback, stay behind
  `when ODIN_OS != .JS`.
- **Textures and models**: image loading (`core:image` is pure Odin and
  builds for the browser; `vendor:stb` otherwise), samplers, mipmaps (WebGPU
  doesn't generate them, a render or compute pass does), glTF loading
  (`vendor:cgltf`).
- **Lighting**: Blinn-Phong, normal maps, shadow maps.
- **Engine structure**: fixed-timestep game loop, input layer, asset
  handling, a debug UI.
- **Arena FPS basics**: a map format, collision, Quake-style player movement
  (strafe jumping), hitscan weapons.
- **Ray tracing**: a BVH built on the CPU and traversed in a WGSL compute
  shader, since WebGPU has no hardware ray tracing. First use: baking
  lightmaps for maps, as Quake did. Real-time effects after that.
- **Beyond**: audio, networking, bots.
