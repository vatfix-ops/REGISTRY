# IDENTITY

## ID Namespaces

All registered components are identified by a permanent ID.

Repository names are descriptive labels. IDs are authoritative.

## Prefix Rules

| Prefix | Layer | Purpose |
|--------|-------|---------|
| `SYS-###` | Core | Truth-bearing systems |
| `SYS-REG-###` | Registry | Registry infrastructure |
| `SUB-STD-###` | Standards | Format and schema specifications |
| `SUB-RULES-###` | Rulesets | Jurisdiction-specific logic |
| `SUB-ADAPT-###` | Adapters | External authority integrations |
| `SUB-AUDIT-###` | Audit | Attestation and evidence |
| `SUB-SDK-###` | SDKs | Implementation libraries |
| `OPS-###` | Operations | Commercial implementations |
| `WEB-###` | Web | Public projection surfaces |
| `GOV-###` | Governance | Security, legal, policy |

## README Header Format

Every registered repository must begin with:

```
<ID>
<NAME>
<One-line role>

STATUS: <STATUS>
REGISTRY: https://vatfix.eu
SNAPSHOT: https://vatfix.eu/REGISTRY_SNAPSHOT.json
```

## Identity Enforcement

CI checks enforce:

- ID present and correct
- STATUS present
- REGISTRY URL present
- SNAPSHOT URL present

Drift from registry snapshot triggers failure.
