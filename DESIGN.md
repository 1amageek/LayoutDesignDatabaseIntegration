# LayoutDesignDatabaseIntegration

## Purpose and Scope

Host-only domain schema and runtime integration. Parent: [LSI](../../DESIGN.md).
This package owns canonical LayoutDocument state and exact PDK binding,
immutable publication and bounded snapshot reading. SwiftPM target boundaries
are listed in [Package.swift](Package.swift). Children:
[Schema](Sources/LayoutDesignDatabaseSchema/DESIGN.md) and
[Runtime](Sources/LayoutDesignDatabaseRuntimeAdapter/DESIGN.md).

## Responsibilities and Boundaries

Schema targets own canonical domain state and exact source bindings. Runtime
adapters compose validated state with DesignDatabase's public runtime contracts.
Domain engines own algorithms; DesignDatabase owns storage and publication.

## Related Designs

| Design | Relationship | Contract Used | Summary | Cautions |
|---|---|---|---|---|
| [LSI](../../DESIGN.md) | parent | Integration boundary | Defines host composition | Host-only dependencies stay outside portable domains |
| [Schema](Sources/LayoutDesignDatabaseSchema/DESIGN.md) | child | Canonical state and plans | Owns retained document meaning | Preserve persisted identity |
| [Runtime](Sources/LayoutDesignDatabaseRuntimeAdapter/DESIGN.md) | child | Exact readers and invalidation | Owns publication/read integration | Caller owns snapshot and budget |
| [Layout](../../Products/semiconductor-layout/DESIGN.md) | depends on | LayoutCore document and validator | Owns geometry and topology semantics | Use the exact admitted producer revision |
| [PDKKit](../../Foundation/PDKKit/DESIGN.md) | depends on | Existing public products pinned by Package.swift | Supplies process semantics | Agree with the composing host revision |
| [PDKDesignDatabaseIntegration](../PDKDesignDatabaseIntegration/DESIGN.md) | depends on | Existing public products pinned by Package.swift | Supplies canonical process facets | Agree with the composing host revision |
| [DesignDatabase](../../Foundation/DesignDatabase/DESIGN.md) | depends on | Exact revision, facets and runtime contribution | Owns storage/revision authority | Fixed public database API |
| [Xcircuite](../../Platform/Xcircuite/DESIGN.md) | used by | Schema and runtime adapter products | Composes host consumers | Resolve exact revisions without overrides |

## Architecture

```text
Domain values + exact source facets -> schema/codec/plan
    -> runtime adapter -> DesignDatabase public runtime -> Xcircuite composition
```

## Contracts and Invariants

[Package.swift](Package.swift) retains immutable revisions shared with the composing
host. PDK identity belongs to [PDKCore](../../Foundation/PDKKit/Sources/PDKCore/Identity/DESIGN.md);
this package retains exact source references without inferring identity from
availability. Existing canonical codecs and source admission own domain state.
PDK input-only database admission does not become producer-output admission.

## Verification and Change Impact

The package manifest consumes the [CoreSpice host deployment contract](../../Products/CoreSpice/DESIGN.md#responsibilities-and-boundaries) through its exact dependency closure. Changes to that contract require resolution and affected host-product verification.

Existing schema/runtime tests own domain behavior. The Runtime child owns actual
public SQLite publication, exact PDK source refusal/invalidation, bounded reads and
retention/reopen evidence. These native host proofs do not establish numerical,
geometry or process qualification beyond the exercised integration contract.

## Final Dependency Floor Compatibility

[Package.swift](Package.swift) owns the final exact CircuiteFoundation, database,
PDK, PDK integration and native layout selectors. Canonical layout/domain source
contracts remain unchanged. The existing public SQLite
`exactPDKBindingAndInvalidation` method verifies this caller's publication, exact
PDK source and unknown-layer refusal, explicit invalidation, bounded live reads,
retained exact reopening and authorization. Existing schema/reader evidence
remains valid. This host-only adoption changes no geometry, model, codec or parser
law and does not qualify an external layout file or manufacturing process.
