# homebrew-apps

腾讯 [ima.copilot](https://ima.qq.com/) 的 Homebrew Tap。

## 安装

```bash
brew tap bobow12333/apps
brew trust --cask bobow12333/apps/ima-copilot  # Homebrew 7+ 需要；旧版可跳过
brew install --cask ima-copilot
```

首次安装前如果 `/Applications/ima.copilot.app` 已存在，请先删除。

## 升级

```bash
brew update
brew upgrade --cask ima-copilot
```

升级前建议退出 ima。

## 卸载

```bash
brew uninstall --cask ima-copilot
```

## 自动更新

`.github/workflows/autobump.yml` 每 6 小时检查一次腾讯的下载配置接口：

- 发现新版本：下载 DMG、计算 SHA256、更新 `Casks/ima-copilot.rb` 并提交。
- 没有新版本：不下载 DMG，直接退出。
- 手动触发：仓库 Actions → autobump → Run workflow。
- 本地检查：`python3 scripts/bump.py`。

cask 版本来自 DMG 文件名（如 `2.6.15,5280`），不是 App 的 `Info.plist` 版本。

## 失败通知

工作流失败时会自动创建或更新一个 GitHub Issue，并附上运行链接。GitHub 会按你的通知设置发送邮件；如果没收到，检查：

- 仓库 Watch → All Activity / Participating
- Settings → Notifications → Actions

## 排查

- `Refusing to load cask ... from untrusted tap`：执行 `brew trust --cask bobow12333/apps/ima-copilot`。
- 自动更新停止：先看 Actions 是否失败；GitHub 的定时任务可能延迟，长期无活动也可能被停用。可手动 Run workflow。
- 下载地址变化：`scripts/bump.py` 只接受 `app-dl.ima.qq.com/mac_channel/ima.copilot_universal_*.dmg`，地址规则变了会失败并创建 Issue。
