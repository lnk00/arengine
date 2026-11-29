pkg := "src"
out := "build/arengine"
# nixpkgs only ships wgpu-native as a shared library
defines := "-define:WGPU_SHARED=true"

# Build and run (debug); extra args go to the program: `just run foo bar`
run *args: _build-dir
    odin run {{pkg}} -debug {{defines}} -out:{{out}} -- {{args}}

# Debug build
build: _build-dir
    odin build {{pkg}} -debug {{defines}} -out:{{out}}

# Optimized build
release: _build-dir
    odin build {{pkg}} -o:speed {{defines}} -out:{{out}}

# Run the package's tests
test: _build-dir
    odin test {{pkg}} -debug {{defines}} -out:{{out}}-test

# Type-check with vet and strict style, no binary
check:
    odin check {{pkg}} -vet -strict-style {{defines}}

# Format sources in place
fmt:
    odinfmt -w {{pkg}}

# Debug build under gdb
debug: build
    gdb --args {{out}}

clean:
    rm -rf build

_build-dir:
    @mkdir -p build
