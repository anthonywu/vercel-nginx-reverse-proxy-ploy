dockerfile := "Dockerfile.vercel"

# List available recipes
default:
    @just --list

# Lint the Dockerfile with hadolint
lint: (_require "hadolint")
    hadolint {{ dockerfile }}

# Format the Dockerfile in place with dockerfmt
fmt: (_require "dockerfmt")
    dockerfmt --write {{ dockerfile }}

# Check formatting without writing (CI-friendly)
fmt-check: (_require "dockerfmt")
    dockerfmt --check {{ dockerfile }}

# Lint + verify formatting
check: lint fmt-check

# Fail with an install hint if a tool is missing
_require tool:
    @command -v {{ tool }} >/dev/null || { echo >&2 "missing: {{ tool }} — install via 'nix profile install nixpkgs#{{ tool }}'"; exit 1; }
