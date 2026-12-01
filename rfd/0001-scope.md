# RFD 0001: Dyokto scope and what stays out

- State: accepted
- Author: @kanywst
- Repository: dyokto/.github
- Discussion: none (founding decision)

The organization was created as `28io` on 2026-12-01 and renamed to Dyokto (Greek *dyo* + *okto*, 28) on 2026-12-02, before any release was cut under the old name.

## Problem

Projects in identity, delegation, and authorization were spread across a personal account and a second organization, next to explainers, experiments, and personal tools. A reader could not tell which repositories were maintained software.

## Decision

Dyokto holds software that decides what crosses a boundary: workload identity, agent delegation, authorization decisions, and enforcement at the edge. A repository joins when it has an Apache-2.0 license, a `SECURITY.md`, green CI, at least one signed release, and OpenSSF Scorecard enabled.

The first members are visado (Rust), omega (Go), and zopa (Zig).

mandatum stays archived at `kanywst/mandatum` and does not join. Its Delegation Assertion format had no producer other than itself; its one consumer, whosent, dropped it on 2026-10-12. The OpenID AuthZEN working group decided on 2026-10-08 (openid/authzen#612) that the acting agent comes from the validated OAuth token rather than a binding field, which is the opposite of how mandatum carried its chain. visado verifies the standard formats (AAT, asor, RFC 8693 `act`) that follow that decision.

## Alternatives

- Move mandatum as an archived reference. Rejected: it changes nothing for readers, and every existing link (pkg.go.dev, upstream issue comments) would depend on redirects.
- Keep everything under the personal account. Rejected: the maintained projects stay mixed with everything else.

## Security

None directly. Moving repositories changes the cosign certificate identity of future releases; each repository documents the identity for releases before and after the move.

## Compatibility

GitHub redirects repository URLs. GitHub Pages project sites, ghcr packages, and Go module paths do not move; each repository's migration handles them.
