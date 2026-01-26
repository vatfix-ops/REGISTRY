# REGISTRY POLICY

## Append-Only Rule

This registry is append-only.

Once an entry is added, it cannot be removed without explicit policy action.

## Removal Policy

Removal requires:

1. Documented justification
2. Governance approval
3. Snapshot re-hash
4. Public audit trail

Removal is exceptional. Default is preservation.

## Naming Rules

- IDs are permanent
- Names are descriptive labels only
- IDs take precedence in all references

## ID Namespaces

| Prefix | Scope |
|--------|-------|
| SYS-### | Systems (truth-bearing) |
| SUB-STD-### | Standards |
| SUB-RULES-### | Rulesets |
| SUB-ADAPT-### | Adapters |
| SUB-AUDIT-### | Audit/attestation |
| SUB-SDK-### | SDKs |
| OPS-### | Operational/commercial |
| WEB-### | Web projection |
| GOV-### | Governance/security/legal |

## Status Values

- `REGISTERED` — Active, authoritative
- `PENDING` — Awaiting alignment
- `COMMERCIAL` — Non-authoritative implementation
- `DEPRECATED` — Superseded (not removed)

## Hash Anchor

The registry snapshot is hash-anchored.

Any modification requires re-hash and re-publication.
