# Layout Database Runtime

## Purpose and Scope
Parent: [Package](../../DESIGN.md). No children. Own contribution, validated
materialization, exact layout reads and PDK-root invalidation.

## Responsibilities and Boundaries
Validate source revision/root and document layers against the exact base PDK.
DesignDatabase owns authenticated admission, storage, publication, retention and
snapshot leases. LayoutCore owns geometry; this adapter adds no geometry algorithm.

## Related Designs
| Design | Relationship | Contract Used | Summary | Cautions |
|---|---|---|---|---|
| [Package](../../DESIGN.md) | parent | Host integration | Composes schema/Runtime | No portable dependency reversal |
| [Schema](../LayoutDesignDatabaseSchema/DESIGN.md) | depends on | Canonical state/pages/plans | Supplies immutable payloads | Preserve v1 identity and document semantics |
| [PDK Runtime](../../../PDKDesignDatabaseIntegration/Sources/PDKDesignDatabaseRuntimeAdapter/DESIGN.md) | depends on | Bounded process reader | Validates exact source PDK | Use public read/contribution contracts |
| [Database](../../../../Foundation/DesignDatabase/DESIGN.md) | depends on | Runtime admission and snapshot lifecycle | Owns revision authority | No private storage bypass |

## Architecture
```text
exact PDK + layout plan -> validate -> immutable pages -> candidate revision
authenticated snapshot -> live read scope -> bounded pages/assembly -> document
    -> exact PDK facet-root comparison -> current state or explicit invalidation
```

## Contracts and Invariants
Reader enters the public Runtime read scope before deciding a facet is absent.
Closed snapshots fail; authenticated handles own new snapshot read admission.
`LayoutDatabaseReadBudget` bounds page/fetch count and document bytes. Its default
byte limit preserves 4,096 canonical 64-KiB pages; callers select positive
representable limits. Returned payload totals are checked before page retention,
and declared/actual bytes before assembly allocation. Root, metadata, contiguous
ordinal, byte-count and canonical-codec checks remain mandatory. Existing explicit
PDK-root invalidation remains separate from the retained document value.

## State, Ownership, and Lifecycle
Immutable Sendable readers/budgets own operation-local counters/pages and one
codec assembly buffer. Caller owns snapshots/providers. Framework row decoding
precedes the returned-page check; no private decoder allocation claim is made.

## Failure, Concurrency, and Constraints
Typed read failures reject excess bytes/corruption without partial/default state.
No latest revision substitution or target-conditioned isolation is added. Native
host Runtime proofs do not establish WASM/Embedded or process qualification.

## Verification and Change Impact
[Integration tests](../../Tests/LayoutDesignDatabaseIntegrationTests/LayoutDatabaseIntegrationTests.swift)
own actual public SQLite closed-absence refusal, exact byte limits/corruption,
unknown-layer refusal, PDK-root invalidation and retention/reopen exact reads.
Changes require Parasitic/Physical/Host exact-consumer checks.
