# User-Level Instructions (akira)

このファイルは Claude Code が user memory として自動読み込みする
全プロジェクト共通の指示です。プロジェクト固有のルールは各プロジェクトの
`CLAUDE.md` / `AGENTS.md` に書きます。

## 共通ルール（言語非依存）

@rules/common/coding-style.md
@rules/common/git-workflow.md
@rules/common/security.md
@rules/common/testing.md
@rules/common/development-workflow.md
@rules/common/code-review.md
@rules/common/agents.md

## カスタムルール（自分専用）

`~/.claude/rules/common/` は upstream 由来の層で、実態と合わない記述はここで直接直す。
自分で追加するルールは `~/.claude/rules/custom/` 配下に置き、ここから import する。

@rules/custom/playwright-route.md
@rules/custom/claude-product-knowledge.md

## 言語別・ドメイン別ルール

`~/.claude/rules/{python,typescript,golang,php,web}/` 配下のルールは
**ここでは import しない**。各ファイルの frontmatter の `paths` に合うファイルを
扱う時だけ読み込ませる。`paths` の無いファイルは毎セッション読み込まれるので、
必ず付ける。

`paths` はセッションの起動ディレクトリが基準で、その外にあるファイルを扱っても
読み込まれない。別のリポジトリを触る作業でルールが要る時は、そのリポジトリで
起動するか、`/cd` で移る。

理由: 全プロジェクトに全言語ルールを常時ロードするのはトークン浪費で、
関係ない言語の指示が混ざるとノイズになる。

## ルールの優先順位

`rules/common/` と言語別ルールが衝突したら、**言語別ルールが優先**する
（specific が general を上書きする）。

## rules / skills の実体

`~/.claude/rules/` と `~/.claude/skills/` は
[hskwakr/dotfiles](https://github.com/hskwakr/dotfiles) への symlink。
ここを編集すると dotfiles の作業ツリーが変わるので、直したら dotfiles 側で
コミットする。
