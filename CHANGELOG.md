# Changelog for graphos-types

All notable changes to this package are documented in this file. The format
follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the
package follows the [Haskell PVP](https://pvp.haskell.org/).

## 0.2.0.0 — 2026-12-14

### Added

- First release, extracted from the Graphos repository (OpenSpec change
  `extract-haskell-libs`). Behaviour is identical to the Graphos modules it
  replaces; only the module names changed.

### Changed

- Re-extracted from the current Graphos sources. The `0.1.0.0` tag of this
  repository was never published to Hackage and carries an older, different
  module set; this version replaces it.
- Adds the graph algebra (`Graphos.Graph.*`), `Graphos.Types.Composition`,
  `Graphos.Types.JGF` and `FileEntry` in `Graphos.Types.Ingest`.
