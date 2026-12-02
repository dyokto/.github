# Requests for Discussion

An RFD records a decision before it is built. The process is a cut-down version of Oxide's [RFD 1](https://rfd.shared.oxide.computer/rfd/0001), with the Go project's rule that most changes start as an [issue](https://github.com/golang/proposal/blob/master/README.md).

## When to write one

Write an RFD before you:

- define or change a wire format, token claim, error code, or API shape,
- depart from an RFC, Internet-Draft, or OpenID spec,
- add a runtime dependency,
- choose a cryptographic primitive or key format,
- start a new repository under Dyokto.

Everything else is an issue or a pull request.

## How

1. Copy [0000-template.md](0000-template.md) to `NNNN-short-title.md` in the repository the decision belongs to (`docs/rfd/`), or here for decisions that span repositories. Take the next free number.
2. Open a pull request with the state set to `discussion`. Discussion happens on the pull request.
3. The pull request stays open for comment for at least 7 days.
4. Merge it with the state set to `accepted`, or close it and record the RFD as `abandoned` with one line on why.

## States

| State | Meaning |
| --- | --- |
| `draft` | Being written; not ready for comment. |
| `discussion` | Open for comment on its pull request. |
| `accepted` | Merged. Implementation follows this text. |
| `abandoned` | Not pursued. The file stays, with the reason. |

An accepted RFD that later turns out wrong is superseded by a new RFD, not edited.

## Index

| Number | Title | State |
| --- | --- | --- |
| 0001 | [Dyokto scope and what stays out](0001-scope.md) | accepted |
| 0002 | [Where repositories live](0002-where-repositories-live.md) | accepted |
