# Dyokto 移行計画

org は 2026-12-01 に `Dyokto` で作り、2026-12-02 に `dyokto` (ギリシャ語 dyo + okto = 28) にリネームした。GitHub の redirect は旧名でも効く。以下、旧名で書いた箇所は Dyokto に読み替える。

kanywst / 0-draft に散っている認可・アイデンティティ系の実装を `github.com/dyokto` に集める。数字と状態は 2026-12-01 に `gh` で確認した値。

## 現状

| repo | 言語 | 最新 release | 状態 | 公開している成果物 |
| --- | --- | --- | --- | --- |
| `kanywst/mandatum` | Go | v0.2.0 | 2026-10-12 に archive。open PR 1 | Go module `github.com/kanywst/mandatum` (pkg.go.dev) |
| `kanywst/visado` | Rust | v0.4.0 | pre-alpha、活発 | crates.io `visado-*` 9 crate、Pages `kanywst.github.io/visado` |
| `kanywst/omega` | Go | v0.15.2 | 活発。open PR 3。0-draft から kanywst へ移った履歴あり (旧名は redirect) | Go module `github.com/kanywst/omega`、ghcr image、Helm chart、Pages `kanywst.github.io/omega` |
| `kanywst/zopa` | Zig | v0.8.0 | alpha。open PR 2 | release の `zopa-vX.wasm` (cosign keyless + SLSA)、ghcr OCI |

`Dyokto` は org 名・user 名ともに未使用 (`gh api orgs/dyokto` / `users/Dyokto` が 404)。

## mandatum: 再開しない、移さない (2026-12-01 決定)

mandatum は `kanywst/mandatum` に archive のまま残す。Dyokto には入れない。

理由:

1. **形式を使う人がいない。** mandatum の Delegation Assertion (`mdt.v` 1) を出すのは mandatum だけだった。唯一の利用者だった `kanywst/whosent` も 2026-10-12 に対応を外した (whosent#11「Mandatum was a private format nobody else produces」)。archive も同じ日。
2. **前提が標準化の場で否定された。** AuthZEN WG は 2026-10-08 に openid/authzen#612 を「COAZ-MCP は trust-anchored な `context.agent` を定義しない。行動中の agent は検証済み OAuth token が運ぶ」で閉じた。#655 (delegation chain の property 名) でも chair が「access token に入っているはずで冗長では」と返していて、同じ方向。mandatum は `context` に独自キーで chain を載せる設計で、ここが真逆。
3. **標準側の受け皿はもうある。** visado が AAT、asor、RFC 8693 `act` の 3 形式の委任チェーンを検証し、Transaction Token で下流に渡している。WG が向かった「token が運ぶ」路線そのもの。mandatum 独自の形式を visado に足す理由はない。

移さない理由: 開発しないものを動かしても得るものがない。動かすと pkg.go.dev の module path、authzen#655 の kt のコメントにあるリンク、CHANGELOG の commit リンクがすべて redirect 頼みになる。Dyokto の入会条件 (署名付き release が出続ける、CI 緑) にも合わない。

残すもの: mandatum の仕様 (`docs/spec/delegation-assertion.md`) と threat model は、visado の設計資料として参照してよい。open のまま残っている dependabot PR #44 は archive 中で merge できないので放置で構わない。

## 判断が要る点

- **DCO が揃っていない**。visado / zopa / mandatum は必須、omega は「不要」と CONTRIBUTING に明記。org のルール (`CLAUDE.md`) は DCO 必須に揃えるので、omega の CONTRIBUTING と CI を移管時に変える。

## GitHub Free の制約 (2026-12 時点で docs を確認)

- org 単位の ruleset と required workflows は Team 以上が必要。Free では repo ごとに ruleset を張る (`scripts/apply-ruleset.sh OWNER/REPO "check" ...` で `rulesets/main.json` を当てる)。
- `.github` repo の SECURITY / CONTRIBUTING / CODE_OF_CONDUCT / SUPPORT / issue forms / PR template は、自前のファイルを持たない repo に継承される。LICENSE は継承されない。issue template は repo に 1 つでもあると org の既定が丸ごと無視される。
- 共通 CI は `workflow-templates/` (actions-audit: zizmor + actionlint) から各 repo に入れる。

## 住み分け

Dyokto に置くのは、出荷していて、仕様に紐づき、release に署名があるものだけ。

| 置き場 | 置くもの | 例 |
| --- | --- | --- |
| `Dyokto` | 認可・アイデンティティ・境界の実装と仕様 | visado, omega, zopa |
| `0-draft` | 解説サイト、調査、私用の repo | athenz-man, identity-deep-dive, vpn-is-the-door, wtfe2 |
| `kanywst` | プロフィール、ネタ、個人ユーティリティ、キュレーション、archive 済みのもの | profile README (将棋)、awesome-authorization、dotfiles、bellman、mandatum |

Dyokto に入れる条件: Apache-2.0、`SECURITY.md`、CI 緑、署名付き release が 1 本以上、Scorecard 有効。満たさない repo は入れない。

## ステップ 1: org 作成とプロファイル反映

状態 (2026-12-01): 1・3・5 と 2 の 2FA 以外は済み。`scripts/bootstrap-org.sh` で org 設定と `dyokto/.github` の push まで反映した。残りは 2FA 必須化、avatar、6。

org をブラウザで作った後は `scripts/bootstrap-org.sh` が 2・3・4 の大半をやる (2FA 必須化と avatar のアップロードだけ手作業)。

1. `Dyokto` org を作る (Free)。owner は kt だけ。
2. org 設定: メンバーに 2FA 必須、base permission は `Read`、repo 作成はメンバー不可、Actions は「GitHub と verified creator の action のみ」+ SHA pin 必須。
3. `dyokto/.github` を public で作り、この workspace の `profile/README.md` と `assets/` を置く。`CLAUDE.md` も置く (各 repo からはコピーで使う。Claude Code の `@import` は repo 外を読めないため)。
4. org avatar に `assets/logo.svg` を PNG 化して設定 (`rsvg-convert -w 512 assets/logo.svg -o logo.png`)。
5. 反映後、`github.com/dyokto` でバナーが表示されることを確認。プロフィールはバナーを `raw.githubusercontent.com/dyokto/.github/main/assets/banner.svg` で参照しているので、push 前は表示されない。
6. org secret に `claude-review.yml` が使う secret を登録し、対象 repo を選択。

## ゴール

Dyokto は、認証・認可を「関所」として作る実装の置き場。デファクトを狙うのは、需要が数字で取れて、その領域を押さえている競合がいないものだけ。それ以外は運用しない。2026-12-05 に全プロダクトの需要と競合を調べて決め直した。

1. **狙うものに絞る**: `mustbreak` と `saysno` に時間を使う。保守に残すのは、運用の手間が小さく、穴を取れているものだけ。
2. **外から見て一つの組織に見える**: どの repo も同じ規約 (DCO、SHA 固定、署名付き release、SECURITY、ブランド) で揃っていて、置き場所のルール (RFD 0002) どおりに repo が集まっている。
3. **star ではなく採用で数える**: 外部のプロジェクトの CI・依存・本番構成に入った数、仕様の Implementation Status や interop への掲載、外部の利用者からの issue・PR。

統合デモ (visado・omega・zopa を一本で動かす) は到達点から外した。

### repo ごとの扱い (2026-12-05)

| 扱い | repo | 理由 |
| --- | --- | --- |
| 狙う | `mustbreak` | 有償の MCP 診断が売れている。公式の conformance と mcp-attest は AS 側の negative、CIMD の SSRF、ID-JAG、AuthZEN を持っていない |
| 狙う | `saysno` | AssumeRoleWithWebIdentity の拒否は SO 上位 2 問で 10 万 / 8.4 万 views、GitHub issue 399 件。GitHub の immutable `sub` で破損が続いている。専用ツールがない |
| 新しく作った | [`trueque`](https://github.com/dyokto/trueque) (RFC 8693 の OSS STS、2026-12-05 作成) | ory/hydra#1218 (+23、2018 年から open。token exchange は Ory の有償版だけ)、keycloak#12076 (+25)、zitadel#7900 (+27)。agentgateway の OSS は STS を外に求める。Go / Rust の汎用 OSS STS はない |
| 保守 | `opa-authzen-plugin`、`wimsey`、`y509`、`visado` | 穴は取れているが需要が小さいか、spec が RFC 前。運用の手間が小さい |
| archive 候補 (2027-03-05 に見直す) | `omega`、`portero`、`mcp-opa-authz`、`zopa`、`laissez`、`whosent`、`spiffe-compliance-checker`、`demo` | 需要が測れないか弱い、または競合が押さえている。omega の token exchange は新しい STS に移す |

archive 候補はすぐには archive しない。見直しまでは新機能も普及の手も入れてよく、2027-03-05 までに外部の利用者からの issue・PR (good first issue の fuzz テストは数えない) か外部の採用が 1 つも付かなかったものを archive する。新しい repo は、競合と需要を数字で調べて通ったものだけ足す。

数え方 (2026-12-14 に決定):

- good first issue から来た PR は、fuzz テストに限らず fix も数えない。数えると good first issue の PR だけで残ってしまう
- 2026-12-05 より前に外部の人が自分から立てた issue (zopa#83 など) は数える

archive する repo は、archive の前に README の冒頭へ「archived。設計の記録として残す」と理由を書く。消さずに凍結する。

### mustbreak の予定

| 時期 | やること |
| --- | --- |
| 2026-12 | zitadel を e2e に入れる (dex、Keycloak に続く 3 実装目) |
| 2027-01 | MCP の TypeScript SDK と Python SDK、cloudflare/workers-oauth-provider に流す。落ちたものは private report |
| 2027-02 | dex か MCP Go SDK に、CI で mustbreak を回す PR を出す |

## 残っている道のり (2026-12-05 時点)

| # | やること | 状態 |
| --- | --- | --- |
| 1 | 統合デモ (`dyokto/demo` か visado の `deploy/`)。omega の SVID → Envoy → visado → omega の AuthZEN PDP → zopa の順で通し、401 / 403 / 200 を出す | `dyokto/demo` を作った (2026-12-05)。最初の到達点から外したので、これ以上は足さない |
| 2 | RFD 0002 で移すと決めた repo の移管: opa-authzen-plugin、wimsey、whosent、spiffe-compliance-checker、y509 | 済 (2026-12-02/03) |
| 3 | mcp-opa-authz の扱い (MIT → Apache-2.0 に変えて移すか、個人に残すか) | 済。Apache-2.0 に変えて移した (2026-12-02/03) |
| 4 | 規約の適用: omega の DCO (CONTRIBUTING と CI)、全 repo に actions-audit (zizmor + actionlint)、visado の release を draft 先行にして immutable releases を有効化 | 未着手 |
| 5 | 各 repo の README 冒頭をブランドに揃える (lockup、1 行、状態) | 未着手 |
| 6 | 立ち上げの発信: dev.to の記事 1 本と、kanywst のプロフィール README からの導線 | 済 (2026-12-03)。記事 <https://dev.to/kanywst/introducing-dyokto-nine-authorization-projects-in-one-org-and-what-the-move-broke-5713> (0-draft/dev.to#35)、プロフィール README から dyokto へのリンク。入口として good first issue を 9 repo に 13 本、Discussions を dyokto/.github で有効化、CONTRIBUTING / SUPPORT / ホームページ / org profile から導線 |
| 7 | 商標の事前調査 (J-PlatPat と USPTO で「dyokto」、区分 9 / 42) | 当面やらない |

## 進捗 (2026-12-02)

visado・omega・zopa の 3 本とも dyokto に移管済み。visado は URL の書き換えまで merge 済み (dyokto/visado#57)、omega と zopa は書き換え PR が出ている (dyokto/omega#260、dyokto/zopa#93)。bellman の registry は kanywst/bellman#508、プロフィールサイトは kanywst/kanywst.github.io#79 と #81。ホームページは <https://dyokto.github.io/> (dyokto/dyokto.github.io)。

## ステップ 2: visado → omega の順に移管

状態 (2026-12-02): visado は移管済み (secrets・environment・ruleset・Pages は引き継がれた)。URL の書き換えは dyokto/visado#57、kanywst 側の参照は kanywst.github.io#79 と bellman#508。omega は org 名の再検討が終わるまで止める (名前を変えるなら、移管済みの repo が少ないうちに変えるほうが安い)。

残る visado 固有の作業: release.yml は release を publish してから asset を upload するので、immutable releases を有効にする前に「draft で作成 → upload → publish」に変える。crates.io の owner に `github:dyokto:maintainers` を足す (team は作成済み。crates.io の token が要るので kt が実行)。OpenSSF Best Practices (project 16930) の repo URL 更新 (Web のみ)。

mandatum を外したので、ステップ 2 は visado と、visado が問い合わせる PDP である omega の組にする。2 つ揃えば統合デモの骨格が Dyokto の中だけで組める。

transfer そのものは redirect が効くので壊れにくい。壊れるのは、URL を名前で焼き込んでいる外部の仕組み。repo ごとに下の共通チェックを回す。

### 共通チェック (各 repo)

1. 移管前に open PR を merge か close しておく (fork 元が変わると作者が困る)。
2. Settings → Transfer → `Dyokto`。旧 `kanywst/<name>` に同名 repo を作らない (redirect が消える)。
3. ruleset / branch protection、Actions の secrets・variables・environments が残っているかを確認し、欠けていれば入れ直す。
4. README・docs・workflow 内の `kanywst/<name>` を `dyokto/<name>` に置換 (badge、clone URL、release URL、Scorecard、pkg.go.dev)。
5. cosign keyless の証明書 identity は workflow の repo パスを含む。新しい release は `https://github.com/dyokto/<name>/.github/workflows/...` で署名されるので、README の `cosign verify-blob --certificate-identity-regexp` 例を更新し、旧 release 用の identity も併記する。SLSA provenance の検証例も同じ。
6. ghcr の package は repo と一緒に移らない。新しい image は `ghcr.io/dyokto/<name>` に出る。旧 `ghcr.io/kanywst/<name>` は残し、README に移転を書く。
7. GitHub Pages の project site は redirect されない。`kanywst.github.io/<name>` → `dyokto.github.io/<name>` で URL が変わるので、homepage 欄と外部リンクを直す。
8. OpenSSF Best Practices / Scorecard の登録 URL を更新。
9. kanywst 側の参照を直す: `kanywst/bellman` の `registry.yaml`、`kanywst.github.io` の `profile.json`、dotclaude の memory。

### visado (先頭)

- 共通チェックの後、`Cargo.toml` の `repository` を `https://github.com/dyokto/visado` にして v0.4.1 を切る。crates.io の表示は次の publish で変わる。
- crates.io の owner に org team を足す: `cargo owner --add github:dyokto:maintainers <crate>` を 9 crate 分。
- Pages の再デプロイ (`pages.yml`) と homepage 欄の更新。
- OpenSSF Best Practices (project 16930) の repo URL を更新。

### omega (2 番目)

- Go module path を `github.com/dyokto/omega` に変え、全 import を書き換えて v0.16.0 を切る (path 変更は別 module 扱い。旧 path の v0.15.2 以前は proxy に残る)。
- Helm chart の `image.repository` 既定値を `ghcr.io/dyokto/omega` に変える。
- CONTRIBUTING を DCO 必須に変え、DCO の check を CI に足す。
- Pages の URL 変更 (`dyokto.github.io/omega`)。

## ステップ 3: zopa の移管、統合デモ、発信

### zopa

- README の release URL と `cosign verify-blob` 例を更新。
- `oci.yml` は `${GITHUB_REPOSITORY,,}` から image 名を作るので、移管後の初回 push で自動的に `ghcr.io/dyokto/zopa` になる。Envoy 設定例の image 参照は手で直す。

### 候補: whosent

`kanywst/whosent` (Go、v0.6.0、委任チェーンを読む TUI。JWT `act` / Biscuit / UCAN / macaroon) は Dyokto の範囲に入る。release は cosign 署名と SBOM 付き。入れるなら Homebrew tap と Scoop bucket が `kanywst/` 配下にあるので、tap の扱い (Dyokto に tap を作るか、kanywst の tap から参照を続けるか) を先に決める。zopa の後に回す。

### 統合デモ

1 本の `dyokto/demo` (または visado の `deploy/` に同居) で次を通しで動かす: omega が SVID を出す → agent A が Envoy 経由で agent B を呼ぶ → visado が SVID と委任チェーンを検証し omega の AuthZEN PDP に問う → 許可なら Transaction Token を付けて通す → Envoy の proxy-wasm で zopa が細粒度のルールを判定する。`docker compose up` 一発で起動し、拒否されるケースを 1 つ入れる。

### 発信

- 各 repo の README 冒頭を揃える (ロゴ、1 行説明、status)。
- 統合デモの手順と構成図を `dyokto/.github` か demo repo の README に置く。
- dev.to に移管とデモの記事を 1 本。外部への投稿は kt の go を取ってから。

## 移管しないもの

- `kanywst` の profile README、awesome-authorization、dotfiles、dotclaude、bellman。
- `kanywst/mandatum` (archive のまま。理由は冒頭)。
- `0-draft` の解説サイト群。Dyokto の repo から参照するのは構わない。
