# Contributing to Dyokto

This is the default guide for Dyokto repositories. A repository's own `CONTRIBUTING.md` adds its build and test commands and wins where the two differ.

## Before you write code

- **Bugs**: open an issue with a reproduction. If it is a security bug, follow [SECURITY.md](https://github.com/dyokto/.github/blob/main/SECURITY.md) instead.
- **Small changes** (a fix, a test, a doc correction): open a pull request directly.
- **Anything that changes a wire format, departs from a spec, adds a dependency, or picks a cryptographic primitive** needs an RFD first. See [rfd/README.md](https://github.com/dyokto/.github/blob/main/rfd/README.md).

## Pull requests

1. One logical change per pull request. Refactors and behaviour changes go in separate commits.
2. Commit messages follow [Conventional Commits](https://www.conventionalcommits.org/): `fix(chain): reject an empty actor list`.
3. Every commit is signed off under the [Developer Certificate of Origin](https://developercertificate.org/): `git commit -s`. CI rejects unsigned commits.
4. Behaviour changes come with tests, including the case that must be denied.
5. The checks in the repository's ruleset must pass, and every review thread must be resolved before merge. Merges are squash merges.

Code follows [STYLE.md](https://github.com/dyokto/.github/blob/main/STYLE.md). AI-assisted contributions follow [AI_POLICY.md](https://github.com/dyokto/.github/blob/main/AI_POLICY.md).

## Conduct

Everyone in a Dyokto space follows the [Code of Conduct](https://github.com/dyokto/.github/blob/main/CODE_OF_CONDUCT.md).

## License

Contributions are licensed under the repository's license (Apache-2.0 unless the repository says otherwise).
