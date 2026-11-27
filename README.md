# arengine

A game engine written in [Odin](https://odin-lang.org/), built as a way to learn graphics programming and game programming in general.

## Goal

The end goal is an arena FPS in the spirit of Quake. I love that style of game, and right now there's no popular title carrying it. So this one might be the next big arena shooter... who knows?

Realistically though, arengine is mainly a learning project: I write everything myself to understand how it works, from the renderer up to the gameplay.

## Status

Early days: the project builds and runs, and that's about it.

## Getting started

The dev environment comes from a Nix flake (Odin compiler, `ols`, `just`, and a debugger). With [direnv](https://direnv.net/) it loads automatically when you enter the directory; otherwise run:

```sh
nix develop
```

Common tasks go through `just`:

| Command        | What it does                          |
| -------------- | ------------------------------------- |
| `just run`     | Debug build and run                   |
| `just build`   | Debug build to `build/arengine`       |
| `just release` | Optimized build                       |
| `just test`    | Run the tests                         |
| `just check`   | Type-check with vet and strict style  |
| `just fmt`     | Format the sources                    |
| `just debug`   | Debug build under gdb                 |
| `just clean`   | Remove the `build/` directory         |
