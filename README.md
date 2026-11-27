# deskcraft Homebrew tap

[deskcraft](https://github.com/deskcraft) のツールを [Homebrew](https://brew.sh) でインストールするための tap です。
A Homebrew tap for installing [deskcraft](https://github.com/deskcraft) tools.

## インストール / Install

```bash
brew tap deskcraft/tap
brew trust deskcraft/tap          # Homebrew 7 以降で必要 / required on Homebrew 7+
brew install --cask clockpane
```

| ツール / Tool | 説明 / Description |
|---|---|
| [Clockpane](https://github.com/deskcraft/clockpane) | デスクトップに置く時計アプリ / A desktop clock for macOS |

## 更新・削除 / Upgrade and uninstall

```bash
brew upgrade --cask clockpane      # 最新版にする / upgrade
brew uninstall --cask clockpane    # 削除する / uninstall
brew uninstall --zap --cask clockpane   # 設定も含めて削除する / also remove settings
```

## 初めて開くとき / Opening for the first time

deskcraft の macOS アプリは Apple の公証を受けていないため、初めて開くときに
システム設定 →「プライバシーとセキュリティ」→「このまま開く」が必要です（インストールの最後にも表示されます）。

deskcraft macOS apps are not notarized by Apple. On first launch, open
System Settings → Privacy & Security and click “Open Anyway” (also shown after installing).

## しくみ / How it works

`Casks/` に各ツールの cask があります。1日1回、GitHub Actions が各ツールの最新のリリースを確かめ、
新しい版があれば cask の版とチェックサムを自動で更新します。

Casks live in `Casks/`. Once a day, GitHub Actions checks each tool’s latest release and updates the
cask’s version and checksum automatically.
