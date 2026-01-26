# GOVERNANCE

## Steward

Initial steward: midiakiasat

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
