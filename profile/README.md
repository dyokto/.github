<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/dyokto/.github/main/assets/banner-dark.png">
  <img alt="Says who? The dyokto officer in a police lineup with five faces labelled 401, 403, expired, forged, and fine." src="https://raw.githubusercontent.com/dyokto/.github/main/assets/banner-light.png">
</picture>

Identity and authorization failure diagnosis: why it was denied, why it is unsafe, and what to fix.

- **[y509](https://github.com/dyokto/y509)** — If your browser connects but `curl` fails, check for missing or misordered intermediate certificates.
- **[mustbreak](https://github.com/dyokto/mustbreak)** — Check whether your OAuth, MCP authorization, ID-JAG or AuthZEN implementation rejects requests it should refuse.
- **[saysno](https://github.com/dyokto/saysno)** — When AWS or Entra rejects an OIDC token, compare its claims with the trust policy offline.

For a multi-service example with Docker Compose, try the [demo](https://github.com/dyokto/demo) with `make agent`.

**[dyokto.github.io](https://dyokto.github.io)** · [Good first issues](https://github.com/search?q=org%3Adyokto+label%3A%22good+first+issue%22+state%3Aopen&type=issues) · [Discussions](https://github.com/dyokto/.github/discussions)

Security issues go to the affected repository's Security tab (Report a vulnerability), privately. Never in a public issue, pull request, or discussion.
