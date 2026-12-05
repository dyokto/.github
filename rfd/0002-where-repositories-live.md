# RFD 0002: Where repositories live

- State: accepted
- Author: @kanywst
- Repository: dyokto/.github
- Discussion: none (owner decision)

## Problem

Work is spread over three owners: the personal account `kanywst`, the organization `0-draft`, and Dyokto. Without a rule, each new repository lands wherever was convenient that day, and Dyokto fills up with things that dilute it.

## Decision

Each repository has exactly one home, decided by what it is, not by how good it is.

| Owner | What lives there | Test |
| --- | --- | --- |
| `dyokto` | Software that others install or run, whose job is authentication, authorization, identity, delegation, or checking trust at a boundary. | Would a stranger deploy this in front of their own system, and does its README cite the spec it implements? |
| `0-draft` | Content and experiments: explainer sites, deep dives, research, catalogs, games, playgrounds, and anything still at v0. Private personal projects too. | Is it mainly something to read or to try once, rather than something to depend on? |
| `kanywst` | The person: profile, dotfiles, personal tooling and its distribution (tap, bucket), curated lists, operations (the maintenance registry), general-purpose tools that are not about auth, and archives. | Is it about kt, or a tool that has nothing to do with authentication or authorization? |

Rules that follow:

1. **Dyokto takes software, not writing about software.** An explainer about Zanzibar stays in `0-draft` even though it is about authorization. A tool that verifies Zanzibar tuples would go to Dyokto.
2. **Dyokto has an entry bar.** Apache-2.0, a `SECURITY.md` (the org default counts), CI that passes, at least one signed release, OpenSSF Scorecard. A repository that fits the scope but not the bar waits in `kanywst` until it does.
3. **Security that is not auth stays personal.** Leak finders, brute-force calculators and pre-install audits are security tools but not authentication or authorization; they stay in `kanywst` unless this RFD is superseded to widen the scope.
4. **Moving out of Dyokto is archiving.** A Dyokto project that stops is archived in place with a pointer, not moved back.
5. **New repositories start in the right place.** Nothing is created in `kanywst` "for now" and moved later; transfers cost redirects, Pages URLs and signing identities.
6. **Distribution follows the project.** A Dyokto project that ships through Homebrew or Scoop keeps using the `kanywst` tap and bucket until Dyokto has its own; the formula points at the Dyokto repository. Tools that run on a developer's machine ship through Homebrew; servers that run behind a proxy or in a cluster (visado, omega, portero) and wasm modules (zopa) ship as release binaries and images only.

## Current placement

Moved to Dyokto: visado, omega, zopa (2026-12-01/02), and opa-authzen-plugin, wimsey, whosent, spiffe-compliance-checker, y509 and mcp-opa-authz (2026-12-02/03; mcp-opa-authz relicensed from MIT to Apache-2.0 first), and mustbreak (2026-12-03; its actions pinned to commit SHAs and OpenSSF Scorecard added first).

Started in Dyokto: saysno, laissez and portero (2026-12-04).

Created in Dyokto: trueque (2026-12-05), started there under rule 5.

Not yet: a2acode. It bridges ACP coding agents to A2A; its approval gate is a careful enforcement point (fail-closed answers bound to the request they name), but the decision comes from the caller, and nobody deploys it as a checkpoint. It becomes a candidate when its approvals can be decided by an AuthZEN PDP instead of a hand-typed answer.

Stay in `kanywst`: kwangmyong, howbad, trust-me-bro, brtc, wtfi2, wtfi3, prpr, chonk, matinee, gitsona, a2acode, awesome-authorization, the tap and bucket, dotfiles, the maintenance registry, the profile site, and the archive of mandatum.

Stay in `0-draft`: authz-playground, zanzibar-paper, and every explainer, deep dive and site.

## Alternatives

- Put all security work under Dyokto. Rejected for now: it turns the org into a portfolio and weakens "says who?" as a statement of what it does.
- Keep explainers next to the software they explain. Rejected: a reader evaluating software should not have to sort it from essays.
