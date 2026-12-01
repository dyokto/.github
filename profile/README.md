<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/dyokto/.github/main/assets/lockup-dark.png">
  <img alt="dyokto" src="https://raw.githubusercontent.com/dyokto/.github/main/assets/lockup-light.png" width="360">
</picture>

**Says who?**

Dyokto builds authentication and authorization software: the checkpoint that asks who you are and who said you could, before anything gets through. Each project ships as one binary or one module, follows the spec it implements, and does not allocate where it does not have to.

## Projects

| Project | What it does | Language |
| --- | --- | --- |
| [visado](https://github.com/dyokto/visado) | `ext_authz` service. Verifies the caller's workload credential and delegation chain, asks an AuthZEN PDP, passes the result downstream as an OAuth Transaction Token. | Rust |
| [omega](https://github.com/kanywst/omega) | SPIFFE-compatible workload identity and an AuthZEN 1.0 PDP in one binary. Cedar policies, federation, tamper-evident audit log, Kubernetes operator. Moving here. | Go |
| [zopa](https://github.com/kanywst/zopa) | Rego-shaped authorization engine for proxy-wasm. ~75 KB, arena-allocated, no dependencies. Moving here. | Zig |

## What the officer says

| <img src="https://raw.githubusercontent.com/dyokto/.github/main/assets/mascot/says-who.png" width="72" alt=""> | <img src="https://raw.githubusercontent.com/dyokto/.github/main/assets/mascot/who-are-you.png" width="72" alt=""> | <img src="https://raw.githubusercontent.com/dyokto/.github/main/assets/mascot/denied.png" width="72" alt=""> | <img src="https://raw.githubusercontent.com/dyokto/.github/main/assets/mascot/allowed.png" width="72" alt=""> | <img src="https://raw.githubusercontent.com/dyokto/.github/main/assets/mascot/expired.png" width="72" alt=""> | <img src="https://raw.githubusercontent.com/dyokto/.github/main/assets/mascot/forged.png" width="72" alt=""> |
| --- | --- | --- | --- | --- | --- |
| says who? | 401 | 403 | fine. | expired | forged |

## Rules

- Apache-2.0. Signed releases with provenance.
- A spec or RFC is cited for every wire format. Where we depart from it, the README says so.
- Numbers in a README come from a benchmark in the repo.

Security reports go to each repository's `SECURITY.md`, not to issues.
