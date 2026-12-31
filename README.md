# 一串 · KeyTomo

自己托管的个人密码管理器。服务和数据库都在你自己的 Cloudflare 账户里。

[官网](https://keytomo.leeguoo.com/zh/) · [English](https://keytomo.leeguoo.com/en/) · [日本語](https://keytomo.leeguoo.com/ja/)

> 开发预览版，没有经过独立安全审计。请只放测试数据，原来的密码库和备份都留着。
>
> Developer preview without an independent security audit. Use test data only.

## 安装 / Install

macOS 和 Linux，arm64 或 x64：

```sh
brew install leeguooooo/tap/keytomo
keytomo setup
```

没有 Homebrew / without Homebrew:

```sh
curl -fsSL https://github.com/leeguooooo/keytomo/releases/latest/download/install.sh | sh
~/.local/bin/keytomo setup
```

在 setup 里选 2，就能在自己的 Cloudflare 上新建服务，需要先装好 Wrangler 4.151.3 或更高版本。[自托管说明](https://keytomo.leeguoo.com/zh/self-host/) · [Self-hosting guide](https://keytomo.leeguoo.com/en/self-host/)

**部署密钥在 `~/.local/share/keytomo/.local/cloud`，请加密备份。** 丢了可能再也登录不了。升级或卸载不会删除它。

**Your deployment keys are in `~/.local/share/keytomo/.local/cloud`. Keep an encrypted backup.** If they are lost, you may not be able to sign in again. Upgrading or uninstalling does not delete them.

## 许可 / License

这个仓库只放安装包，不是开源项目。个人和其他非商业用途免费，商用、改作和再分发需要另外授权，请开 issue 联系。条款见 [LICENSE](LICENSE)，第三方部分见 [NOTICE](NOTICE)。

This repository holds the packages only. KeyTomo is not open source. It is free for personal and other noncommercial use. Commercial use, modified versions and redistribution need permission: please open an issue.

KeyTomo 是独立项目，与 Bitwarden 没有关联。KeyTomo is not affiliated with or endorsed by Bitwarden.
