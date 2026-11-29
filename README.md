# Arm Reference

A static reference for AArch64 instructions and Arm system registers, generated
from Arm’s XML and XSLT bundles. Inspired by [Jon’s Arm Reference by Jon Palmisciano](https://arm.jonpalmisc.com/).

This repository hosts only the site generator and its supporting files. The
build downloads the original XML and XSLT directly from Arm and generates the
reference pages locally. Generated output is kept out of version control.

![Arm Reference showing Pagefind search and the AArch64 ADD immediate instruction encoding](docs/arm-reference.png)

## License

The [MIT license](LICENSE) applies only to original work authored for this
repository. Arm’s XML, XSLT, and documentation, including Arm
material in the generated pages, are subject to Arm’s terms.

## Run locally

1. Install [just](https://just.systems/) 1.56 or newer,
   [uv](https://docs.astral.sh/uv/), `wget`, `tar`, and either
   `sha256sum` or `shasum`.
2. Run `just` from the repository root.
3. Open [http://127.0.0.1:8000](http://127.0.0.1:8000).
