set positional-arguments
set shell := ["bash", "-euo", "pipefail", "-c"]

default:
    @just --justfile workflow.just --list

# Run a recipe from the project's Justfile in its development shell.
task recipe *args:
    @nix develop --command just --justfile Justfile -- "$@"

build: (task "build")

fmt: (task "fmt")

lint: (task "lint")

dev: (task "dev")

serve: (task "serve")

schema: (task "schema")
