```
SYS-REG-001
REGISTRY
Authoritative registry and governance

STATUS: REGISTERED
REGISTRY: https://vatfix.eu
SNAPSHOT: https://vatfix.eu/REGISTRY_SNAPSHOT.json
```

Registered system. Identity governed by VATFIX registry.

---

## Purpose

This repository contains the authoritative registry for VATFIX.

It defines:

- What is registered
- Identity namespaces
- Append-only policy
- Hash-anchored snapshots

## Contents

- `REGISTRY_SNAPSHOT.json` — Hash-anchored registry state
- `POLICY.md` — Append-only rules, removal policy
- `IDENTITY.md` — ID namespaces, prefix rules
- `AUTHORITATIVE_INDEX.md` — What counts as registered
- `FAILURE_CODES.json` — Registry enforcement codes

## Verification

Fetch the snapshot:

```
https://vatfix.eu/REGISTRY_SNAPSHOT.json
```

Compare against repository README headers.

## Policy

- Append-only by default
- Removal requires explicit governance action
- IDs are permanent
- Names are labels only
