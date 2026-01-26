# FORK RESISTANCE

## Hostile Fork Detection

### Registry Hash Divergence

Any fork that modifies `REGISTRY_SNAPSHOT.json` without following append-only rules creates a divergent hash.

Detection:
- Compare registry hashes
- Divergent hash = unauthorized fork
- Original hash = authoritative

### ID Namespace Conflicts

Forks cannot reuse existing IDs:
- `SUB-ADAPT-001` is permanently assigned to `vatfix/vatfix-vies-adapter`
- Fork attempting to use `SUB-ADAPT-001` = namespace violation
- New forks must use new ID namespaces (e.g., `FORK-###`)

### Authority Claims Without Proof

Fork claiming VATFIX authority must provide:
- Registry hash matching `vatfix/REGISTRY`
- Signature chain from authorized stewards
- No such proof = unauthorized claim

## Brand Capture Resistance

### Namespace Protection

- `vatfix/*` repositories are protected via `vatfix/LEGAL/TRADEMARK.md`
- Only `vatfix/REGISTRY` can authorize new `vatfix/*` repos
- Unauthorized use = trademark violation

### Detection Mechanisms

1. **Registry Snapshot Verification**
   - Check `vatfix/REGISTRY/REGISTRY_SNAPSHOT.json` hash
   - Verify against published hash
   - Mismatch = potential fork

2. **ID Verification**
   - All IDs must be unique in registry
   - Duplicate IDs = namespace violation
   - Unknown IDs = potential fork

3. **Schema Verification**
   - Schemas must match `vatfix/VATFIX@v1.0.0-final` hashes
   - Divergent schemas = unauthorized modification
   - Custom schemas = non-conformant

## Response to Hostile Fork

1. **Public Notice**
   - Document fork in `vatfix/REGISTRY/FORK_RESISTANCE.md`
   - Publish registry hash comparison
   - Clarify authority boundaries

2. **Legal Action**
   - Trademark violation if `vatfix` namespace used
   - Refer to `vatfix/LEGAL/TRADEMARK.md`

3. **Technical Isolation**
   - Fork cannot claim registry authority
   - Fork cannot reuse IDs
   - Fork must use distinct namespace

## Fork Simulation Results

[To be populated after stress-test]
