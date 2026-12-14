# graphos-types

[![ci](https://github.com/jeremiepas/graphos-types/actions/workflows/ci.yml/badge.svg)](https://github.com/jeremiepas/graphos-types/actions/workflows/ci.yml)

Core graph types and graph algebra.

The data model of the [Graphos](https://github.com/jeremiepas/Graphos) code
knowledge-graph builder, as a standalone library: nodes, edges, relations,
confidence levels, communities, analysis records, the `graph.json` and JSON
Graph Format (JGF) document contracts, and the in-memory `Graph` value with
its algebra (construction, queries, structural analysis, indexes, mutations
and diffs). The other `graphos-*` libraries build on it.

## Modules

| Module | Contents |
| --- | --- |
| `Graphos.Types` | re-export hub of the type modules below |
| `Graphos.Types.Node` | `Node`, `NodeId`, `FileType`, presence bits and extra fields |
| `Graphos.Types.Edge` | `Edge`, `EdgeId`, `Relation`, `Confidence` |
| `Graphos.Types.Graph` | `Extraction`, `CommunityId`, `CommunityMap`, `GraphDiff`, `PushMode` |
| `Graphos.Types.Analysis` | analysis records: god nodes, surprising connections, cluster quality, hierarchies |
| `Graphos.Types.Composition` | per-community composition metadata |
| `Graphos.Types.GraphFile` | the `graph.json` schema version and key contract |
| `Graphos.Types.JGF` | JSON Graph Format document codec |
| `Graphos.Types.Ingest` | ingest index and file-entry records |
| `Graphos.Types.Writer` | incremental writer handle |
| `Graphos.Graph` | the `Graph` value and its algebra (re-export hub) |
| `Graphos.Graph.Core / Query / Analysis / Index / Mutation / Diff / Bounded / FGL / DirHash` | graph construction, traversal, structural analysis, label indexes, mutations, diffs, bounded expansion, fgl conversion, directory hashes |

## Example

```haskell
import Graphos.Types (emptyExtraction)
import Graphos.Graph (buildGraph, gNodes)
import qualified Data.Map.Strict as Map

main :: IO ()
main = print (Map.size (gNodes (buildGraph True emptyExtraction)))
```

## Using it

The package is not on Hackage yet. Depend on it from a `cabal.project`:

```cabal
source-repository-package
  type: git
  location: https://github.com/jeremiepas/graphos-types.git
  tag: <commit or tag>
```

and add `graphos-types` to your `build-depends`.

## Development

The dev shell is [devenv](https://devenv.sh) (GHC 9.10, cabal, HLS,
hspec-discover), the same toolchain as Graphos:

```console
devenv shell -- bash -c 'cabal build all --flag dev && cabal test all --flag dev'
```

`--flag dev` turns warnings into errors.

## Continuous integration

`.github/workflows/ci.yml` builds and tests every push and pull request on a
GitHub-hosted Ubuntu runner, with the toolchain from `devenv.nix`. Actions are
pinned to commit SHAs and the workflow token is read-only.

## Releasing to Hackage

Releases are manual; no workflow uploads anything. To publish a version:

1. Bump `version:` in `graphos-types.cabal` and add a `CHANGELOG.md` entry.
2. For a package that depends on other `graphos-*` packages, publish those
   first and drop the `source-repository-package` stanzas from
   `cabal.project`.
3. `cabal check && cabal sdist`
4. `cabal upload dist-newstyle/sdist/graphos-types-<version>.tar.gz` (candidate),
   check the candidate page, then `cabal upload --publish ...`.
5. `cabal haddock --haddock-for-hackage && cabal upload --documentation --publish dist-newstyle/graphos-types-<version>-docs.tar.gz`
6. Tag the commit `v<version>` and push the tag.

Uploading needs the maintainer's Hackage credentials (`~/.config/cabal/config`
or `--token`); none are stored in this repository.

## License

MIT, see [LICENSE](LICENSE).
