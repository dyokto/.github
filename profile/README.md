<picture>
  <img alt="28io — system boundary and authorization control" src="https://raw.githubusercontent.com/28io/.github/main/assets/banner.svg" width="100%">
</picture>

# 28io

Code that sits at the boundary.

28io builds the software that decides what crosses a boundary: who a workload is, who an agent acts for, and whether this request gets through. Each project ships as one binary or one module, follows the spec it implements, and does not allocate where it does not have to.

## Focus

- **Systems and edge.** Enforcement points that run inside the proxy or next to it: Envoy `ext_authz`, proxy-wasm, I/O-bound routing.
- **Autonomy and authorization.** Delegation chains for AI agents, workload identity, decisions over OpenID AuthZEN.
- **Zero overhead.** Single binaries, arena allocation, no runtime you did not ask for.

## Projects

| Project | What it does | Language |
| --- | --- | --- |
| [visado](https://github.com/28io/visado) | `ext_authz` service for agent traffic. Verifies the workload credential and the delegation chain, asks an AuthZEN PDP, passes the result downstream as an OAuth Transaction Token. | Rust |
| [omega](https://github.com/28io/omega) | SPIFFE-compatible workload identity and an AuthZEN 1.0 PDP in one binary. Cedar policies, federation, tamper-evident audit log, Kubernetes operator. | Go |
| [zopa](https://github.com/28io/zopa) | Rego-shaped authorization engine for proxy-wasm. ~75 KB, arena-allocated, no dependencies. | Zig |
| [mandatum](https://github.com/28io/mandatum) | Specification for signed, attenuating delegation chains rooted in a human sponsor. Archived at v0.2.0; visado carries the implementation forward. | Go |

## Rules

- Apache-2.0. Signed releases with provenance.
- A spec or RFC is cited for every wire format. Where we depart from it, the README says so.
- Numbers in a README come from a benchmark in the repo.

Security reports go to each repository's `SECURITY.md`, not to issues.
