# Layout Database Schema

## Purpose and Scope
Parent: [Package](../../DESIGN.md). No children. Own canonical LayoutDocument
state, exact PDK source binding, codec, immutable pages and import/mutation plans.

## Responsibilities and Boundaries
Retain layout content and topology without source availability locators. LayoutCore
owns geometry/document semantics; DesignDatabase owns storage and publication.

## Related Designs
| Design | Relationship | Contract Used | Summary | Cautions |
|---|---|---|---|---|
| [Package](../../DESIGN.md) | parent | Integration scope | Composes schema and Runtime | Host-only targets |
| [Runtime](../LayoutDesignDatabaseRuntimeAdapter/DESIGN.md) | used by | Canonical codec/pages/plans | Validates exact base and publishes state | Preserve document meaning |
| [Layout](../../../../Products/semiconductor-layout/DESIGN.md) | depends on | LayoutDocument/validator | Supplies geometry and topology values | Producer changes require codec/consumer checks |
| [PDK schema](../../../PDKDesignDatabaseIntegration/Sources/PDKDesignDatabaseSchema/DESIGN.md) | depends on | Process state and source binding | Supplies exact process identity | Preserve source revision/root |

## Architecture
```text
PDK state + exact binding + LayoutDocument/source identity -> codec -> pages/plan
```

## Contracts and Invariants
State accepts existing input/output layout source identities in GDSII/OASIS/DEF.
It requires a nonempty document with a top cell and valid LayoutCore structure.
Identity-keyed arrays are canonicalized; decoded documents must already satisfy
that ordering. Existing v1 schema/binding manifest, 64-KiB pages and physical
content identities remain unchanged. Import plans bind one exact base revision.

## Verification and Change Impact
[Integration tests](../../Tests/LayoutDesignDatabaseIntegrationTests/LayoutDatabaseIntegrationTests.swift)
own canonical encoding, structural and exact-import refusal. Runtime tests own
persisted PDK binding. Changes require Parasitic/Physical/Host consumer checks.
