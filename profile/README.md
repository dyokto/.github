<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/dyokto/.github/main/assets/lockup-dark.png">
  <img alt="dyokto" src="https://raw.githubusercontent.com/dyokto/.github/main/assets/lockup-light.png" width="360">
</picture>

**Says who?**

Dyokto makes authentication and authorization software: the part of a system that checks who you are and what you are allowed to do. One maintainer, three projects, none of them 1.0 yet.

**[dyokto.github.io](https://dyokto.github.io)**

| Project | What it does | Language | Status |
| --- | --- | --- | --- |
| [visado](https://github.com/dyokto/visado) | Checks every request behind Envoy: workload credential, delegation chain, policy decision. Passes the answer on as an OAuth transaction token. | Rust | v0.4, pre-alpha |
| [omega](https://github.com/dyokto/omega) | Workload identity and authorization decisions in one binary: SPIFFE, an AuthZEN PDP, a tamper-evident audit log. | Go | v0.15, pre-1.0 |
| [zopa](https://github.com/dyokto/zopa) | A ~75 KB policy engine that runs inside the proxy as WebAssembly. | Zig | v0.8, alpha |

| <img src="https://raw.githubusercontent.com/dyokto/.github/main/assets/mascot/says-who.png" width="72" alt=""> | <img src="https://raw.githubusercontent.com/dyokto/.github/main/assets/mascot/who-are-you.png" width="72" alt=""> | <img src="https://raw.githubusercontent.com/dyokto/.github/main/assets/mascot/denied.png" width="72" alt=""> | <img src="https://raw.githubusercontent.com/dyokto/.github/main/assets/mascot/allowed.png" width="72" alt=""> | <img src="https://raw.githubusercontent.com/dyokto/.github/main/assets/mascot/expired.png" width="72" alt=""> | <img src="https://raw.githubusercontent.com/dyokto/.github/main/assets/mascot/forged.png" width="72" alt=""> |
| --- | --- | --- | --- | --- | --- |
| says who? | 401 | 403 | fine. | expired | forged |

Security problems go to the repository's Security tab, privately, not to an issue.
