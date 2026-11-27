pkg := "src"
out := "build/arengine"

# Build and run (debug); extra args go to the program: `just run foo bar`
run *args: _build-dir
    odin run {{pkg}} -debug -out:{{out}} -- {{args}}

# Debug build
build: _build-dir
    odin build {{pkg}} -debug -out:{{out}}

# Optimized build
release: _build-dir
    odin build {{pkg}} -o:speed -out:{{out}}

# Run the package's tests
test: _build-dir
    odin test {{pkg}} -debug -out:{{out}}-test

# Type-check with vet and strict style, no binary
check:
    odin check {{pkg}} -vet -strict-style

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
