<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/dyokto/.github/main/assets/lockup-dark.png">
  <img alt="dyokto" src="https://raw.githubusercontent.com/dyokto/.github/main/assets/lockup-light.png" width="360">
</picture>

**Says who?**

Dyokto makes authentication and authorization software: the part of a system that checks who you are and what you are allowed to do. One maintainer, nine projects, most of them still before 1.0.

**[dyokto.github.io](https://dyokto.github.io)**

### At the door

| | Project | What it does | Language | Status |
| --- | --- | --- | --- | --- |
| <img src="https://raw.githubusercontent.com/dyokto/.github/main/assets/projects/visado.png" width="64" height="64" alt="visado"> | [visado](https://github.com/dyokto/visado) | Checks every request behind Envoy: workload credential, delegation chain, policy decision. | Rust | v0.4, pre-alpha |
| <img src="https://raw.githubusercontent.com/dyokto/.github/main/assets/projects/zopa.png" width="64" height="64" alt="zopa"> | [zopa](https://github.com/dyokto/zopa) | A ~75 KB policy engine that runs inside the proxy as WebAssembly. | Zig | v0.8, alpha |
| <img src="https://raw.githubusercontent.com/dyokto/.github/main/assets/projects/opa-authzen-plugin.png" width="64" height="64" alt="opa-authzen-plugin"> | [opa-authzen-plugin](https://github.com/dyokto/opa-authzen-plugin) | Open Policy Agent answering the OpenID AuthZEN Authorization API. | Go | v0.12 |

### Identity and decisions

| | Project | What it does | Language | Status |
| --- | --- | --- | --- | --- |
| <img src="https://raw.githubusercontent.com/dyokto/.github/main/assets/projects/omega.png" width="64" height="64" alt="omega"> | [omega](https://github.com/dyokto/omega) | SPIFFE workload identity and an AuthZEN PDP in one binary, with a tamper-evident audit log. | Go | v0.15, pre-1.0 |
| <img src="https://raw.githubusercontent.com/dyokto/.github/main/assets/projects/wimsey.png" width="64" height="64" alt="wimsey"> | [wimsey](https://github.com/dyokto/wimsey) | Reference implementation of the IETF WIMSE drafts. | Rust | v0.10 |

### Agents

| | Project | What it does | Language | Status |
| --- | --- | --- | --- | --- |
| <img src="https://raw.githubusercontent.com/dyokto/.github/main/assets/projects/mcp-opa-authz.png" width="64" height="64" alt="mcp-opa-authz"> | [mcp-opa-authz](https://github.com/dyokto/mcp-opa-authz) | MCP server that gives AI agents authorization answers from Rego or any AuthZEN PDP. | Go | v0.7 |
| <img src="https://raw.githubusercontent.com/dyokto/.github/main/assets/projects/whosent.png" width="64" height="64" alt="whosent"> | [whosent](https://github.com/dyokto/whosent) | Reads a delegation chain and shows who is at the root and where authority narrows. | Go | v0.6 |

### Inspection

| | Project | What it does | Language | Status |
| --- | --- | --- | --- | --- |
| <img src="https://raw.githubusercontent.com/dyokto/.github/main/assets/projects/y509.png" width="64" height="64" alt="y509"> | [y509](https://github.com/dyokto/y509) | X.509 chain inspector that catches what browsers forgive. | Go | v1.17 |
| <img src="https://raw.githubusercontent.com/dyokto/.github/main/assets/projects/spiffe-compliance-checker.png" width="64" height="64" alt="spiffe-compliance-checker"> | [spiffe-compliance-checker](https://github.com/dyokto/spiffe-compliance-checker) | Checks SPIFFE artifacts against every MUST in the spec. | Go | v0.8 |

| <img src="https://raw.githubusercontent.com/dyokto/.github/main/assets/mascot/says-who.png" width="72" alt=""> | <img src="https://raw.githubusercontent.com/dyokto/.github/main/assets/mascot/who-are-you.png" width="72" alt=""> | <img src="https://raw.githubusercontent.com/dyokto/.github/main/assets/mascot/denied.png" width="72" alt=""> | <img src="https://raw.githubusercontent.com/dyokto/.github/main/assets/mascot/allowed.png" width="72" alt=""> | <img src="https://raw.githubusercontent.com/dyokto/.github/main/assets/mascot/expired.png" width="72" alt=""> | <img src="https://raw.githubusercontent.com/dyokto/.github/main/assets/mascot/forged.png" width="72" alt=""> |
| --- | --- | --- | --- | --- | --- |
| says who? | 401 | 403 | fine. | expired | forged |

Want to help? Pick a [good first issue](https://github.com/search?q=org%3Adyokto+label%3A%22good+first+issue%22+state%3Aopen&type=issues), or ask in [Discussions](https://github.com/dyokto/.github/discussions).

Security problems go to the repository's Security tab, privately, not to an issue.
