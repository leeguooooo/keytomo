<p align="center"><img src="https://raw.githubusercontent.com/leeguooooo/keytomo-server/rewrite/ui/mark.svg" width="88" alt=""></p>
<h1 align="center">キートモ · KeyTomo</h1>
<p align="center"><strong>パスワードを、自分の Cloudflare アカウントに。</strong></p>
<p align="center"><a href="README.md">English</a> · <a href="README.zh-CN.md">简体中文</a> · 日本語</p>
<p align="center"><a href="https://keytomo.leeguoo.com/ja/">公式サイト</a> · <a href="https://github.com/leeguooooo/keytomo-server/blob/rewrite/README.ja.md">ソースと機能紹介</a> · <a href="https://github.com/leeguooooo/keytomo-server/blob/rewrite/README.ja.md#乗り換える理由">乗り換える理由</a> · <a href="https://keytomo.leeguoo.com/ja/migrate/">移行</a></p>

<p align="center"><img src="https://raw.githubusercontent.com/leeguooooo/keytomo-server/rewrite/docs/vault.ja.png" width="80%" alt="架空のアカウントを表示した KeyTomo の Web 画面"></p>

> [!WARNING]
> **開発者向けプレビューです。テストデータだけを使ってください。** 第三者によるセキュリティ監査は受けていません。元の保管庫とバックアップは残しておいてください。

KeyTomo は 1 人で使うセルフホスト型のパスワードマネージャーです。サーバーとデータベースは自分の Cloudflare アカウントで動き、検証済みの Bitwarden クライアントからも接続できます。このリポジトリにはパッケージだけを置いています。ソースは [keytomo-server](https://github.com/leeguooooo/keytomo-server) にあります。

## インストール

macOS と Linux（arm64、x64）に対応しています。Homebrew を使う場合：

```sh
brew install leeguooooo/tap/keytomo
keytomo --lang ja setup
```

Homebrew を使わない場合：

```sh
curl -fsSL https://github.com/leeguooooo/keytomo/releases/latest/download/install.sh | sh
"$HOME/.local/bin/keytomo" --lang ja setup
```

setup で **2** を選ぶと、自分の Cloudflare アカウントにサーバーを作成します。Wrangler 4.151.3 以上が必要です。手順は[セルフホストの説明](https://keytomo.leeguoo.com/ja/self-host/)をご覧ください。

> [!IMPORTANT]
> デプロイ用の鍵は `~/.local/share/keytomo/.local/cloud` にあります。暗号化してバックアップしてください。失うとログインできなくなるおそれがあります。アップグレードやアンインストールでは削除されません。

## その他のプラットフォーム

Android には[プレビュー版 APK](https://keytomo.leeguoo.com/ja/android/) があります。iPhone は TestFlight の内部テストのみです。ブラウザー拡張機能と macOS アプリの状態は[対応プラットフォーム](https://github.com/leeguooooo/keytomo-server/blob/rewrite/README.ja.md#対応プラットフォーム)をご覧ください。

## ライセンス

KeyTomo はオープンソースではありません。個人利用などの非商用目的では [PolyForm Strict 1.0.0](LICENSE) のもと無料で使えます。商用利用、改変版の作成、再配布には許可が必要ですので、[Issue](https://github.com/leeguooooo/keytomo/issues) でご連絡ください。第三者の著作物は [NOTICE](NOTICE) をご覧ください。

KeyTomo は独立したプロジェクトです。Bitwarden との提携や承認関係はありません。
