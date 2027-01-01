# homebrew-apps

腾讯 [ima.copilot](https://ima.qq.com/)、Pake 打包 App（DeepSeek、Twitter）、[PopAgent](https://popagent.ai/) 和 Meta [Muse](https://ai.meta.com/muse/download/) 的 Homebrew Tap。

## 安装

先添加 tap：

```bash
brew tap bobow12333/apps
```

### ima.copilot

```bash
brew trust --cask bobow12333/apps/ima-copilot  # Homebrew 7+ 需要；旧版可跳过
brew install --cask ima-copilot
```

首次安装前如果 `/Applications/ima.copilot.app` 已存在，请先删除。

### DeepSeek（Pake 打包版）

这是 Pake 打包的 DeepSeek 网页版，**不是 DeepSeek 官方桌面客户端**。

```bash
brew trust --cask bobow12333/apps/deepseek-pake
brew install --cask deepseek-pake
```

首次安装前如果 `/Applications/DeepSeek.app` 已存在，请先删除。

### Twitter（Pake 打包版）

这是 Pake 打包的 Twitter 网页版，**不是 Twitter 官方桌面客户端**。

```bash
brew trust --cask bobow12333/apps/twitter-pake
brew install --cask twitter-pake
```

首次安装前如果 `/Applications/Twitter.app` 已存在，请先删除。

### PopAgent

PopAgent 官方 macOS 版，需要 macOS 15+，分别提供 Apple Silicon 和 Intel 版本。

```bash
brew trust --cask bobow12333/apps/popagent
brew install --cask popagent
```

首次安装前如果 `/Applications/PopAgent.app` 已存在，请先删除。

### Muse

Meta Muse 官方 macOS 版，需要 macOS 15+，通用二进制（Apple Silicon 和 Intel）。

```bash
brew trust --cask bobow12333/apps/muse-meta
brew install --cask muse-meta
```

首次安装前如果 `/Applications/Muse.app` 已存在，请先删除。

## 升级

```bash
brew update
brew upgrade --cask ima-copilot
brew upgrade --cask deepseek-pake
brew upgrade --cask twitter-pake
brew upgrade --cask popagent
brew upgrade --cask muse-meta
```

升级前建议退出对应 App。

## 卸载

```bash
brew uninstall --cask ima-copilot
brew uninstall --cask deepseek-pake
brew uninstall --cask twitter-pake
brew uninstall --cask popagent
brew uninstall --cask muse-meta
```

## 自动更新

| 工作流 | 来源 | 时间 |
|---|---|---|
| `ima-autobump.yml` | 腾讯 ima 下载配置接口 | 每 6 小时，:17 |
| `deepseek-autobump.yml` | Pake GitHub Releases | 每 6 小时，:27 |
| `twitter-autobump.yml` | Pake GitHub Releases | 每 6 小时，:57 |
| `popagent-autobump.yml` | PopAgent 官方下载重定向 | 每 6 小时，:37 |
| `muse-meta-autobump.yml` | Meta Muse Sparkle appcast | 每 6 小时，:47 |

- 发现新版本：下载 DMG、计算 SHA256、更新对应 cask 并提交。
- 没有新版本：不下载 DMG，直接退出。
- 手动触发：仓库 Actions → 对应 workflow → Run workflow。
- 本地检查：`python3 scripts/bump_ima.py` / `python3 scripts/bump_deepseek.py` / `python3 scripts/bump_twitter.py` / `python3 scripts/bump_popagent.py` / `python3 scripts/bump_muse.py`。

版本来源：

- ima：DMG 文件名，如 `2.6.15,5280`，不是 App 的 `Info.plist` 版本。
- DeepSeek：Pake release tag，如 `3.21.0`，不是 App 的 `Info.plist` 版本（固定 `1.0.0`）。
- Twitter：Pake release tag，如 `3.23.0`，不是 App 的 `Info.plist` 版本（固定 `1.0.0`）。
- PopAgent：官方下载重定向后的 DMG 文件名，如 `1.1.9`，Arm 与 Intel 版本必须一致。
- Muse：Meta Sparkle appcast 的 `shortVersionString`，如 `20.1`。下载地址是带签名的 `fbcdn.net` URL，会定期过期，自动更新会同步刷新。

## 失败通知

工作流失败时会自动创建或更新一个 GitHub Issue，并附上运行链接。GitHub 会按你的通知设置发送邮件；如果没收到，检查：

- 仓库 Watch → All Activity / Participating
- Settings → Notifications → Actions

## 排查

- `Refusing to load cask ... from untrusted tap`：执行对应的 `brew trust --cask bobow12333/apps/<cask>`。
- 自动更新停止：先看 Actions 是否失败；GitHub 的定时任务可能延迟，长期无活动也可能被停用。可手动 Run workflow。
- ima 下载地址变化：`scripts/bump_ima.py` 只接受 `app-dl.ima.qq.com/mac_channel/ima.copilot_universal_*.dmg`，地址规则变了会失败并创建 Issue。
- DeepSeek 下载地址变化：`scripts/bump_deepseek.py` 只接受 `github.com/tw93/Pake/releases/download/*/DeepSeek.dmg`，规则变了会失败并创建 Issue。
- Twitter 下载地址变化：`scripts/bump_twitter.py` 只接受 `github.com/tw93/Pake/releases/download/*/Twitter.dmg`，规则变了会失败并创建 Issue。
- PopAgent 下载地址变化：`scripts/bump_popagent.py` 只接受 `download.popagent.ai/uploads/files/<id>/PopAgent-<version>[-x86_64].dmg`，规则变了会失败并创建 Issue。
- Muse 下载地址变化：`scripts/bump_muse.py` 只接受 `scontent*.xx.fbcdn.net/v/t39.*/*.dmg` 且带 `oh`/`oe` 参数的签名地址，规则变了会失败并创建 Issue。
- Muse 安装失败 `403 not_eligible`：官方静态入口 `muse.ai/api/hatch/app-download/mac` 有地区限制；本 tap 使用 appcast 的签名地址，不依赖该入口。如果签名地址过期，在本地执行 `python3 scripts/bump_muse.py` 并提交，或等待下一次自动更新。
