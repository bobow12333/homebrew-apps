# AGENTS.md

## 项目定位

这是 `bobow12333/homebrew-apps`，目前包含五个 cask：

- `ima-copilot`：腾讯 **ima.copilot** 官方 DMG。
- `deepseek-pake`：Pake 打包的 DeepSeek 网页版，**不是** DeepSeek 官方客户端。
- `twitter-pake`：Pake 打包的 Twitter 网页版，**不是** Twitter 官方客户端。
- `popagent`：Tutu Studio 的 **PopAgent** 官方 DMG。
- `muse-meta`：Meta **Muse** 官方 DMG。

用户安装方式：

```bash
brew tap bobow12333/apps

brew trust --cask bobow12333/apps/ima-copilot
brew install --cask ima-copilot

brew trust --cask bobow12333/apps/deepseek-pake
brew install --cask deepseek-pake

brew trust --cask bobow12333/apps/twitter-pake
brew install --cask twitter-pake

brew trust --cask bobow12333/apps/popagent
brew install --cask popagent

brew trust --cask bobow12333/apps/muse-meta
brew install --cask muse-meta
```

升级方式：

```bash
brew update
brew upgrade --cask ima-copilot
brew upgrade --cask deepseek-pake
brew upgrade --cask twitter-pake
brew upgrade --cask popagent
brew upgrade --cask muse-meta
```

## 目录结构

```
Casks/ima-copilot.rb                     # ima.copilot
Casks/deepseek-pake.rb                   # Pake 打包的 DeepSeek
Casks/twitter-pake.rb                    # Pake 打包的 Twitter
Casks/popagent.rb                        # PopAgent
Casks/muse-meta.rb                       # Meta Muse
scripts/bump_ima.py                      # 更新 ima-copilot
scripts/bump_deepseek.py                 # 更新 deepseek-pake
scripts/bump_twitter.py                  # 更新 twitter-pake
scripts/bump_popagent.py                 # 更新 popagent
scripts/bump_muse.py                     # 更新 muse-meta
.github/workflows/ima-autobump.yml       # ima：每 6 小时，:17
.github/workflows/deepseek-autobump.yml  # DeepSeek：每 6 小时，:27
.github/workflows/twitter-autobump.yml   # Twitter：每 6 小时，:57
.github/workflows/popagent-autobump.yml  # PopAgent：每 6 小时，:37
.github/workflows/muse-meta-autobump.yml # Muse：每 6 小时，:47
README.md                                # 用户文档
```

## 关键事实

### ima.copilot

- Cask token：`ima-copilot`
- App bundle：`ima.copilot.app`
- Bundle ID：`com.tencent.imamac`
- 官方配置 API：
  `https://ima.qq.com/cgi-bin/fe_config_proxy/get_rainbow_config?group=ima-download-config&key=download-config`
- 取版本路径：`official.mac.url`
- 版本来源：DMG 文件名，例如 `ima.copilot_universal_1018_2.6.15_5280.dmg` → cask 版本 `2.6.15,5280`
- **不要**使用 App 的 `Info.plist` 版本（当前是 `150.0.7871.5469`，不是 ima 版本号）
- 下载域名只允许：`https://app-dl.ima.qq.com/mac_channel/ima.copilot_universal_*.dmg`
- 页面 JS 里硬编码的 fallback 是旧版，**不要**作为更新源
- App 是 universal（x86_64 + arm64），已公证，最低 macOS 12

### DeepSeek（Pake）

- Cask token：`deepseek-pake`
- App bundle：`DeepSeek.app`
- Bundle ID：`com.pake.a9a7d02`
- 来源：`https://api.github.com/repos/tw93/Pake/releases/latest`
- 资产名：`DeepSeek.dmg`
- 版本来源：release tag，例如 `V3.21.0` → cask 版本 `3.21.0`
- **不要**使用 App 的 `Info.plist` 版本（固定 `1.0.0`，没有意义）
- 下载地址只允许：`https://github.com/tw93/Pake/releases/download/*/DeepSeek.dmg`
- 签名者是 wei tang（`5EH69Y5X38`），不是 DeepSeek 官方
- App 是 universal（x86_64 + arm64），已公证，最低 macOS 10.13

### Twitter（Pake）

- Cask token：`twitter-pake`
- App bundle：`Twitter.app`
- Bundle ID：`com.pake.a3b6e17`
- 来源：`https://api.github.com/repos/tw93/Pake/releases/latest`
- 资产名：`Twitter.dmg`
- 版本来源：release tag，例如 `V3.23.0` → cask 版本 `3.23.0`
- **不要**使用 App 的 `Info.plist` 版本（固定 `1.0.0`，没有意义）
- 下载地址只允许：`https://github.com/tw93/Pake/releases/download/*/Twitter.dmg`
- 签名者是 wei tang（`5EH69Y5X38`），不是 Twitter 官方
- App 是 universal（x86_64 + arm64），已公证，最低 macOS 10.13

### PopAgent

- Cask token：`popagent`
- App bundle：`PopAgent.app`
- Bundle ID：`ai.popagent.app`
- 官网：`https://popagent.ai/`
- 官方下载入口：
  - Apple Silicon：`https://popagent.ai/downloads/popagent.dmg`
  - Intel：`https://popagent.ai/downloads/popagent-intel.dmg`
- 下载入口会重定向到带文件 ID 的固定地址：
  `https://download.popagent.ai/uploads/files/<id>/PopAgent-<version>.dmg`（arm）
  `https://download.popagent.ai/uploads/files/<id>/PopAgent-<version>-x86_64.dmg`（intel）
- 版本来源：重定向后的 DMG 文件名，例如 `PopAgent-1.1.9.dmg` → cask 版本 `1.1.9`，与 App 的 `Info.plist` 一致；Arm 与 Intel 版本必须一致
- **每次发版文件 ID 会变**，更新时 `version`、两个 `url`、两个 `sha256` 必须一起改
- 下载地址只允许：`https://download.popagent.ai/uploads/files/<id>/PopAgent-<version>[-x86_64].dmg`
- 两架构是分开的 DMG，**不是 universal**；arm 和 intel 各自维护 sha256
- 签名者：Tutu Studio LLC（`F7XSYU74AS`），已公证，最低 macOS 15
- 官网还有 Linux CLI 和 iOS 版，不在本 cask 范围

### Muse

- Cask token：`muse-meta`（避免与官方 `homebrew/cask/muse` 冲突）
- App bundle：`Muse.app`
- Bundle ID：`com.meta.endo`
- 下载页：`https://ai.meta.com/muse/download/`
- 更新源（Sparkle appcast）：
  `https://www.facebook.com/endo/release/appcast.xml?channel=production`
- 版本来源：appcast 的 `sparkle:shortVersionString`，例如 `20.1`，与 App 的 `Info.plist` 一致
- 下载地址是带签名的 `fbcdn.net` URL，必须带 `oh`、`oe` 查询参数；`oe` 是十六进制过期时间，签名会滚动刷新（约 4 天有效），**会过期**
- 下载地址只允许：`https://scontent[-...].xx.fbcdn.net/v/t39.<id>-<n>/<file>.dmg?...`，且必须有 `oh` 和 `oe`
- 不要使用 `https://muse.ai/api/hatch/app-download/mac`：该入口有地区限制，当前网络返回 `403 not_eligible`；官方 Homebrew cask `muse` 已因签名 URL 问题被禁用
- App 是 universal（x86_64 + arm64），已公证，最低 macOS 15（Sequoia）
- 签名者：Meta Platforms, Inc.（`V9WTTPBFK9`）
- `uninstall` 退出 `com.meta.endo`；`zap` 路径与官方 cask 一致

## 修改 cask 的硬性规则

1. `version`、`sha256`、`url` 必须一起更新。
2. 不要改成 `version :latest`。
3. 不要加 `auto_updates true`。
   这两种都会导致普通 `brew upgrade` 跳过该 cask。
4. 不要用 `sha256 :no_check`。
5. ima 的 macOS 依赖写成：
   ```ruby
   depends_on macos: :monterey
   ```
   不要用字符串比较写法 `">= :monterey"`，Homebrew 7 会警告。
6. ima 的 `livecheck` 里 API 返回的 `value` 是 **JSON 字符串**，需要二次 `JSON.parse`。
7. DeepSeek 的 URL 用 `V#{version}` 拼接，通常只改 `version` 和 `sha256`。
8. PopAgent 的 `on_arm` / `on_intel` 两个块各自有 `sha256` 和 `url`，URL 用 `#{version}` 拼接；更新时两个块的 URL（文件 ID）和 hash 都要改。
9. PopAgent 的 macOS 依赖写成：
   ```ruby
   depends_on macos: :sequoia
   ```
10. Muse 的 macOS 依赖写成：
    ```ruby
    depends_on macos: :sequoia
    ```
11. Muse 的 `url` 是带签名的短期地址，由 `scripts/bump_muse.py` 维护；不要手动写死旧签名，URL 刷新时保留同一个 `sha256`（同一路径），路径变化才重新下载计算 hash。
12. Twitter 的 URL 用 `V#{version}` 拼接，通常只改 `version` 和 `sha256`。
13. 手动改版本时，先跑对应脚本，正常情况下不要手写 hash。

## 常用命令

本地检查是否有新版本（已是最新时不会下载 DMG）：

```bash
python3 scripts/bump_ima.py
python3 scripts/bump_deepseek.py
python3 scripts/bump_twitter.py
python3 scripts/bump_popagent.py
python3 scripts/bump_muse.py
```

校验 cask 能正常解析（不安装）：

```bash
TAPDIR="$(brew --repository)/Library/Taps/local/homebrew-apps-test"
rm -rf "$TAPDIR"
mkdir -p "$TAPDIR/Casks"
cp Casks/*.rb "$TAPDIR/Casks/"

for cask in ima-copilot deepseek-pake twitter-pake popagent muse-meta; do
  brew trust --cask "local/apps-test/$cask"
  brew info --json=v2 --cask "local/apps-test/$cask"
  brew untrust --cask "local/apps-test/$cask"
done

brew untap local/apps-test
```

校验 workflow：

```bash
for wf in .github/workflows/*.yml; do
  ruby -ryaml -e 'YAML.load_file(ARGV[0]); puts "#{ARGV[0]} ok"' "$wf"
done
```

`bash -n` 校验：对每个 workflow 的 `run` 块执行，修改后至少确认没有 shell 语法错误。

安装测试（会写入 `/Applications`，只在确认需要时执行）：

```bash
brew install --cask ima-copilot
brew install --cask deepseek-pake
brew install --cask twitter-pake
brew install --cask popagent
brew install --cask muse-meta
brew list --cask --versions ima-copilot deepseek-pake twitter-pake popagent muse-meta
```

## 自动更新流程

### ima

`.github/workflows/ima-autobump.yml`：

1. 每 6 小时运行一次，也支持手动 `workflow_dispatch`。
2. 执行 `scripts/bump_ima.py`。
3. 版本变化时下载 DMG、计算 SHA256、修改 `Casks/ima-copilot.rb`。
4. 有 diff 才 commit + push。

### DeepSeek

`.github/workflows/deepseek-autobump.yml`：

1. 每 6 小时运行一次，也支持手动 `workflow_dispatch`。
2. 执行 `scripts/bump_deepseek.py`。
3. 从 Pake 最新 release 里找 `DeepSeek.dmg`，版本变化时下载、计算 SHA256、修改 `Casks/deepseek-pake.rb`。
4. 有 diff 才 commit + push。

### Twitter

`.github/workflows/twitter-autobump.yml`：

1. 每 6 小时运行一次，也支持手动 `workflow_dispatch`。
2. 执行 `scripts/bump_twitter.py`。
3. 从 Pake 最新 release 里找 `Twitter.dmg`，版本变化时下载、计算 SHA256、修改 `Casks/twitter-pake.rb`。
4. 有 diff 才 commit + push。

### PopAgent

`.github/workflows/popagent-autobump.yml`：

1. 每 6 小时运行一次，也支持手动 `workflow_dispatch`。
2. 执行 `scripts/bump_popagent.py`。
3. 解析两个官方下载重定向，确认版本一致且 URL 在白名单内；版本变化时下载两个 DMG、分别计算 SHA256，修改 `Casks/popagent.rb` 的版本、两个 URL 和两个 hash。
4. 有 diff 才 commit + push。

### Muse

`.github/workflows/muse-meta-autobump.yml`：

1. 每 6 小时运行一次，也支持手动 `workflow_dispatch`。
2. 执行 `scripts/bump_muse.py`。
3. 从 Meta Sparkle appcast 解析最新 `shortVersionString` 和签名 DMG 地址，校验 URL 白名单；版本变化时下载 DMG、计算 SHA256，修改 `Casks/muse-meta.rb` 的版本、URL 和 hash。
4. 版本未变但签名 URL 将在 48 小时内过期时，只刷新 `url`（同一路径不重新下载、不改 hash）；路径变化时重新下载并更新 hash。
5. 有 diff 才 commit + push。

五个 workflow 失败时都会创建或更新 GitHub Issue，附上 Actions 运行链接；GitHub 默认失败通知仍会发给仓库 owner。

Workflow 权限：`contents: write`、`issues: write`。

## 修改脚本的约定

- 只用 Python 标准库，不要引入依赖。
- 下载必须流式写临时文件，不要一次性读入内存。
- 先比较版本，版本没变就退出，避免每 6 小时下载 DMG。
- 必须保留 URL 白名单校验。
- ima 脚本保留腾讯 API 的二次 JSON 解析。
- DeepSeek 脚本必须确认最新 release 里存在 `DeepSeek.dmg`，缺失时失败而不是写坏 URL。
- Twitter 脚本必须确认最新 release 里存在 `Twitter.dmg`，缺失时失败而不是写坏 URL。
- PopAgent 脚本必须解析两个架构的重定向、要求版本一致、保留两个 URL 白名单，并分别计算 sha256。
- Muse 脚本必须从 appcast 解析版本和签名 URL、保留 `scontent*.xx.fbcdn.net` + `oh`/`oe` 白名单校验，并在过期前刷新 URL；同一路径刷新 URL 不重新下载 DMG。
- 修改后用 mock 数据测试版本解析和 cask 改写，不要直接用真实 DMG 做单元测试。
- 失败时用非零退出码，让 workflow 进入失败通知流程。

## 已知限制

- 腾讯的配置 API 不是公开稳定契约，字段或路径变化会导致 ima 自动更新失败。
- Pake 最新 release 可能缺少 `DeepSeek.dmg` 或 `Twitter.dmg`；脚本会失败并创建 Issue。
- PopAgent 的下载地址包含文件 ID，每次发版会变；重定向规则或文件名变化会导致自动更新失败并创建 Issue。
- Muse 的签名下载地址约 4 天过期；workflow 只在剩余有效期不足 48 小时时刷新并提交，用户需要先 `brew update` 才能拿到新 URL。appcast 结构或签名 host/参数变化会导致自动更新失败并创建 Issue。
- Muse 官方静态入口 `muse.ai/api/hatch/app-download/mac` 有地区限制，不作为下载地址。
- GitHub API 有速率限制；DeepSeek 和 Twitter workflow 里用 `GITHUB_TOKEN` 提高限额。
- 同版本重传不会被发现（五个脚本只比较版本号；Muse 额外在下载路径变化时重算 hash）。
- GitHub 定时任务可能延迟，长期无活动可能被禁用；可手动 Run workflow。
- Homebrew 7+ 必须 `brew trust`，否则报 `Refusing to load cask ... from untrusted tap`。
- 用户如果之前手动安装过 `/Applications/ima.copilot.app`、`/Applications/DeepSeek.app`、`/Applications/Twitter.app`、`/Applications/PopAgent.app` 或 `/Applications/Muse.app`，需要先删除。
- 升级前建议退出对应 App。
- ima DMG 约 366 MB，安装后约 744 MB；DeepSeek DMG 约 12 MB，安装后约 27 MB；Twitter DMG 约 10.7 MB，安装后约 22 MB；PopAgent DMG arm 约 31.8 MB、intel 约 36.6 MB；Muse DMG 约 114 MB，安装后约 283 MB。

## 给 Agent 的工作约定

- 先读本文件和 `README.md`，再改代码。
- 只做任务需要的改动，不引入新依赖、不重构无关文件。
- 改 cask 后必须跑上面的 cask 校验。
- 改 workflow 后必须跑 YAML 和 `bash -n` 校验。
- 不要提交 token、PAT、SMTP 密码等敏感信息。
- 不要手动修改自动生成的版本号；优先修对应脚本。
- 不要为了“以后可能用到”增加配置项或抽象。
- 如果腾讯、Pake、PopAgent 或 Meta Muse 接口变化，优先更新 API 路径、`URL_RE` 和 `livecheck`，不要在 cask 里写死过期 URL。
