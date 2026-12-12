### Patch Updates

- Removed `rdf-toolkit.jar` from the repository. `tools/setup.cmd` now downloads the pinned version (v2.0) from the [EDM Council's releases](https://github.com/edmcouncil/rdf-toolkit/releases) and verifies its SHA-256 checksum. Existing contributors should re-run `tools/setup.cmd` after pulling this change. Issue [#981](https://github.com/semanticarts/gist/issues/981).
