set dotenv-load
set positional-arguments

site_host := "127.0.0.1"
site_port := "8000"
site_directory := "dist"
site_url := "http://" + site_host + ":" + site_port

[doc("Download, build, and serve the site at " + site_url + ".")]
default: download build serve

# Download the A-profile Arm XML bundles.
download:
    ./download.sh

# Build the A-profile reference site.
build:
    uv run --locked python generate.py --output {{quote(site_directory)}}

# Serve the built site on localhost.
serve port=site_port directory=site_directory:
    uv run --locked python -m http.server --bind {{quote(site_host)}} --directory "$2" "$1"

# Check Python lint and formatting.
[script("bash")]
lint:
    set -euo pipefail
    uv run --locked ruff check generate.py
    uv run --locked ruff format --check generate.py

# Remove ignored files and preserve Jujutsu metadata.
clean:
    git clean -fdX -e '!/.jj' -e '!/.jj/**'
