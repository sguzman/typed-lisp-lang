# Staged resource caching

This proposal extends [staged resources](STAGED-RESOURCES-PROPOSAL.md). The desired default is to retain a successful resource snapshot indefinitely. A resource may declare a freshness duration. The syntax and detailed rules below are proposals.

## Two kinds of cached result

1. A resource snapshot records the result of an authorized build-time retrieval.
2. A derived artifact records a computation over identified inputs, including snapshot content.

A resource snapshot can be reused without contacting its source. A derived artifact can be reused when its relevant inputs and computation are unchanged. Keep these decisions separate so changing a transformation does not necessarily repeat a network request.

## Candidate declarations

```lisp
;; Illustrative syntax
(resource hn-stories
  (needs Http)
  (cache forever)
  (fetch-top-stories 100))

(resource recent-hn-stories
  (needs Http)
  (cache (ttl (hours 2)))
  (fetch-top-stories 100))

(let [highest (Result Int FetchError)]
  (comptime (highest-points recent-hn-stories)))
```

Omitting `cache` means `forever`. The example names a resource declaration that evaluates to a snapshot value. The exact declaration and refresh command syntax remain open.

## Freshness

| Policy | Reuse rule |
| --- | --- |
| `forever` | Reuse a matching successful snapshot until explicitly refreshed, invalidated or evicted. Do not poll the source for changes. |
| `ttl` | Reuse while the elapsed time since the last successful retrieval or validation is less than the duration. At or after expiry, retrieve or revalidate before using it. |

A TTL is checked when a build needs the resource. It does not start a background timer or change an executable that has already been built. Rebuilding after expiry may produce a different executable. A runtime resource needs its own runtime cache policy.

Use a recorded UTC retrieval or validation time for a cache persisted across builds. Treat a timestamp in the future or an unreliable clock as stale. An HTTP conditional response can refresh the validation time when it confirms the same stored representation. The original content hash remains unchanged.

## Cache identity and invalidation

A resource key should include the provider identity and version, operation, normalized arguments, relevant configuration and an authorization scope identifier. Separate private scopes and never put raw credentials in keys or logs. Authorization to access a cached snapshot is still required.

Record content hashes and provenance with each snapshot. Use atomic writes and verify stored content before reuse. A missing, corrupt or incompatible entry is a cache miss.

A derived artifact key should include the computation and compiler versions, relevant build and target settings, and hashes of its inputs. When a refreshed snapshot has the same content hash, downstream artifacts can still be reused. If the content changes, affected artifacts must be recomputed. Compiler source changes can invalidate derived artifacts without invalidating an unchanged resource request.

## Retrieval failures and control

The proposed default is to store successful retrievals only. If a missing or expired snapshot cannot be retrieved, report the failure to the build or to the program's typed error handling. Do not silently use stale data. A separate explicit stale-on-error policy could be considered later.

Provide a way to refresh or invalidate a named resource. Offline builds may use an acceptable cached snapshot or an explicitly pinned one. If no acceptable snapshot exists, fail with a diagnostic. A pinned snapshot with an expected content hash supports reproducible builds. A TTL alone does not guarantee reproducibility.

## Examples of build behavior

- First build at 09:00 retrieves a two-hour resource and computes its maximum score.
- A build at 10:30 reuses the snapshot and any matching derived artifact.
- A build at 11:00 or later retrieves or revalidates it. An unchanged response can preserve the derived artifact.
- An executable produced at 09:00 retains its embedded value even after 11:00.

## Open decisions

- Final syntax, duration units and whether a policy can be overridden at a use site.
- How to expose refresh, invalidation, pinning and offline modes through build tooling.
- Cache storage, eviction, authorization scope representation and provenance retention.
- Whether provider-specific validation and explicit stale-on-error are supported.
- Which external operations are eligible for caching. Side-effecting writes should not be memoized as read-only snapshots.
