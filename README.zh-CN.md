<p align="center"><img src="https://raw.githubusercontent.com/leeguooooo/keytomo-server/rewrite/ui/mark.svg" width="88" alt=""></p>
<h1 align="center">一串 · KeyTomo</h1>
<p align="center"><strong>密码库放在你自己的 Cloudflare 账户里。</strong></p>
<p align="center"><a href="README.md">English</a> · 简体中文 · <a href="README.ja.md">日本語</a></p>
<p align="center"><a href="https://keytomo.leeguoo.com/zh/">官网</a> · <a href="https://github.com/leeguooooo/keytomo-server/blob/rewrite/README.zh-CN.md">源码和功能介绍</a> · <a href="https://github.com/leeguooooo/keytomo-server/blob/rewrite/README.zh-CN.md#为什么要换过来">为什么要换过来</a> · <a href="https://keytomo.leeguoo.com/zh/migrate/">迁移</a></p>

<p align="center"><img src="https://raw.githubusercontent.com/leeguooooo/keytomo-server/rewrite/docs/vault.zh-CN.png" width="80%" alt="KeyTomo 网页版，账号均为虚构"></p>

> [!WARNING]
> **开发预览版，请只用测试数据。** KeyTomo 还没有经过独立安全审计。原来的密码库和备份都留着。

KeyTomo 是给一个人用的自托管密码管理器。服务和数据库都在你自己的 Cloudflare 账户里，测过的 Bitwarden 客户端也能连。这个仓库只放安装包，源码在 [keytomo-server](https://github.com/leeguooooo/keytomo-server)。

## 安装

支持 macOS 和 Linux，arm64 或 x64。用 Homebrew：

```sh
brew install leeguooooo/tap/keytomo
keytomo --lang zh-CN setup
```

不用 Homebrew：

```sh
curl -fsSL https://github.com/leeguooooo/keytomo/releases/latest/download/install.sh | sh
"$HOME/.local/bin/keytomo" --lang zh-CN setup
```

在 setup 里选 **2**，就能在自己的 Cloudflare 上新建服务，需要先装好 Wrangler 4.151.3 或更高版本。每一步见[自托管说明](https://keytomo.leeguoo.com/zh/self-host/)。

> [!IMPORTANT]
> 部署密钥在 `~/.local/share/keytomo/.local/cloud`，请加密备份。丢了可能再也登录不了。升级或卸载不会删除它。

## 其他平台

Android 有[预览版 APK](https://keytomo.leeguoo.com/zh/android/)，iPhone 仅在 TestFlight 内部测试。浏览器扩展和 macOS 应用的状态见[平台列表](https://github.com/leeguooooo/keytomo-server/blob/rewrite/README.zh-CN.md#支持的平台)。

## 许可

KeyTomo 不是开源软件。个人和其他非商业用途免费，条款见 [PolyForm Strict 1.0.0](LICENSE)。商用、改作和再分发需要另外授权，请[开 Issue](https://github.com/leeguooooo/keytomo/issues) 联系。第三方部分见 [NOTICE](NOTICE)。

KeyTomo 是独立项目，与 Bitwarden 没有隶属或背书关系。
