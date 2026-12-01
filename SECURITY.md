# Security policy

This is the default policy for every Dyokto repository that does not carry its own `SECURITY.md`. A repository's own file wins.

## Reporting

Report through GitHub private vulnerability reporting: the repository's **Security** tab, then **Report a vulnerability**. Do not open a public issue, pull request, or discussion.

Include the version or commit, the configuration, a minimal reproduction, and what an attacker gains. A report that comes with a failing test gets fixed first.

## What to expect

| Step | Time |
| --- | --- |
| Acknowledgement | 7 days |
| Assessment (accepted, declined, or more information needed) | 14 days |
| Fix released, or advisory published with a workaround | 60 days |

The 60-day limit holds even if a fix is not ready: the advisory goes out with what is known. If we need longer, we say why in the report thread before the deadline.

Fixes ship as a new release with a GitHub Security Advisory and, where it applies, a CVE. The advisory names the reporter unless they ask otherwise.

## Supported versions

Only the latest minor release receives fixes. Before 1.0, that is the only supported line.

## Scope

In scope: anything that lets a request through that policy denies, lets a forged or expired credential verify, leaks key material or tokens, or crashes or exhausts the process from untrusted input.

Out of scope: findings that need control of the configuration, the policy, or the host; denial of service that needs traffic volume rather than a crafted input; scanner output without a reachable path; features the README marks experimental.

There is no bug bounty.
