# AUTHORITATIVE INDEX

## What Counts as "Registered"

A component is registered when:

1. It appears in `REGISTRY_SNAPSHOT.json`
2. Its README contains the correct identity header
3. Identity CI passes
4. Status is `REGISTERED`

## What Does Not Count

- Forks
- Mirrors
- Implementations without registry entry
- Repositories without identity headers

## Source of Truth

The registry snapshot is the source of truth.

If a repository claims registration but does not appear in the snapshot, the claim is invalid.

If the snapshot lists a repository but the repository lacks the identity header, the registration is incomplete.

## Verification

To verify registration:

1. Fetch `https://vatfix.eu/REGISTRY_SNAPSHOT.json`
2. Check for component ID
3. Verify repository README header matches snapshot

No other verification method is authoritative.
