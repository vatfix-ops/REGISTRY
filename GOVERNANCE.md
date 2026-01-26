# GOVERNANCE

## Stewards

Initial steward: midiakiasat

### Multi-Steward Quorum Rules

Registry modifications require quorum approval:

- **Single steward**: Append-only operations (new IDs, status changes)
- **Two stewards**: Policy changes, removal proposals
- **Three stewards**: Succession planning, fork-resistance measures

Quorum is enforced via:
- Signed commits from multiple stewards
- CI verification of commit signatures
- Registry snapshot includes steward signatures

### Succession / Fork-Resistance Mechanics

**Succession:**
- Steward succession requires:
  1. Current steward declaration of intent
  2. Two additional steward approvals
  3. Registry snapshot update with new steward list
  4. Cryptographic handoff (signature chain)

**Fork Resistance:**
- Authority is cryptographic, not organizational
- Registry hash anchors are immutable
- Any fork must:
  - Start new ID namespace (cannot reuse SUB-###)
  - Cannot claim VATFIX authority without registry hash
  - Brand protection via `vatfix/LEGAL` policies
- Hostile forks are detectable via:
  - Registry hash divergence
  - ID namespace conflicts
  - Authority claims without registry proof

**Brand Capture Resistance:**
- `vatfix` namespace is protected via `vatfix/LEGAL/TRADEMARK.md`
- Only `vatfix/REGISTRY` can authorize new `vatfix/*` repositories
- Unauthorized use of `vatfix` prefix is trademark violation
- Registry snapshot is source of truth for authorized repos

## Promotion Rules

Promotion rules are mechanical, not discretionary.

### Standards

- Standards are REGISTERED when `FINAL.md` exists with version, schema hash, and failure code hash.
- CI enforces `FINAL.md` requirement for REGISTERED status.
- No new standards without new SUB-STD-### IDs.

### Adapters

- Adapters start as PENDING (contract-only).
- Implementation allowed only on `implementation/*` branches.
- Code allowed only if `IMPLEMENTATION.md` is non-empty.
- Merge to `main` requires REGISTRY status change to REGISTERED.
- Status flip is append-only operation in `REGISTRY_SNAPSHOT.json`.

### SDKs

- SDKs remain PENDING until at least one adapter is REGISTERED.
- SDKs must be transport-only (I/O only, no parsing/validation/decision logic).
- Version tags blocked until adapter promotion.

### Registry

- Registry is LOCKED (`LOCKED: true` in `REGISTRY_SNAPSHOT.json`).
- Only append operations allowed (new system IDs).
- CI fails on any diff that does not append new IDs.
- Registry tagged `v1.0.0-freeze`.

## Authority

Authority is cryptographic + registry, not reputation.

- Schemas locked via hashes in `FINAL.md` and `SEMANTICS_LOCK.json`.
- Failure codes locked via hashes in `FINAL.md` and `FAILURE_CODES_LOCK.json`.
- Registry integrity via `content_hash` in `REGISTRY_SNAPSHOT.json`.

## Commercial Implementations

Commercial implementations (e.g., VATFix-Plus) are subordinate:

- Must import schemas from `vatfix/VATFIX@v1.0.0-final` only.
- CI fails on local schema copies.
- `SUBORDINATE_LOCK.json` documents authority binding.
