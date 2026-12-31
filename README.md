<p align="center"><img src="https://raw.githubusercontent.com/leeguooooo/keytomo-server/rewrite/ui/mark.svg" width="88" alt=""></p>
<h1 align="center">KeyTomo</h1>
<p align="center"><strong>Your passwords, on your own Cloudflare account.</strong></p>
<p align="center">English · <a href="README.zh-CN.md">简体中文</a> · <a href="README.ja.md">日本語</a></p>
<p align="center"><a href="https://keytomo.leeguoo.com/en/">Website</a> · <a href="https://github.com/leeguooooo/keytomo-server/blob/rewrite/README.md">Source and features</a> · <a href="https://github.com/leeguooooo/keytomo-server/blob/rewrite/README.md#why-switch">Why switch</a> · <a href="https://keytomo.leeguoo.com/en/migrate/">Migrate</a></p>

<p align="center"><img src="https://raw.githubusercontent.com/leeguooooo/keytomo-server/rewrite/docs/vault.en.png" width="80%" alt="KeyTomo web vault with fictional accounts"></p>

> [!WARNING]
> **Developer preview. Use test data only.** KeyTomo has not had an independent security audit. Keep your current vault and backups.

KeyTomo is a self-hosted password manager for one person. The server and database run in your own Cloudflare account, and tested Bitwarden clients can connect to it. This repository holds the packages. The source is in [keytomo-server](https://github.com/leeguooooo/keytomo-server).

## Install

For macOS and Linux, on arm64 or x64. With Homebrew:

```sh
brew install leeguooooo/tap/keytomo
keytomo --lang en setup
```

Without Homebrew:

```sh
curl -fsSL https://github.com/leeguooooo/keytomo/releases/latest/download/install.sh | sh
"$HOME/.local/bin/keytomo" --lang en setup
```

In setup, choose **2** to create a server on your Cloudflare account. This needs Wrangler 4.151.3 or later. The [self-hosting guide](https://keytomo.leeguoo.com/en/self-host/) covers each step.

> [!IMPORTANT]
> Your deployment keys are in `~/.local/share/keytomo/.local/cloud`. Keep an encrypted backup. If you lose them, you may not be able to sign in again. Upgrading or uninstalling does not delete them.

## Other platforms

Android has a [preview APK](https://keytomo.leeguoo.com/en/android/). iPhone is in internal TestFlight only. The [platform list](https://github.com/leeguooooo/keytomo-server#platforms) shows the status of the browser extensions and the macOS app.

## License

KeyTomo is not open source. It is free for personal and other noncommercial use under [PolyForm Strict 1.0.0](LICENSE). Commercial use, modified versions and redistribution need permission, so please [open an issue](https://github.com/leeguooooo/keytomo/issues). Third-party parts are listed in [NOTICE](NOTICE).

KeyTomo is an independent project. It is not affiliated with or endorsed by Bitwarden.
