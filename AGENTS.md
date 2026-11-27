# AGENTS.md

## 项目定位

这是 `bobow12333/homebrew-apps`，目前包含两个 cask：

- `ima-copilot`：腾讯 **ima.copilot** 官方 DMG。
- `deepseek-pake`：Pake 打包的 DeepSeek 网页版，**不是** DeepSeek 官方客户端。

用户安装方式：

```bash
brew tap bobow12333/apps

brew trust --cask bobow12333/apps/ima-copilot
brew install --cask ima-copilot

brew trust --cask bobow12333/apps/deepseek-pake
brew install --cask deepseek-pake
```

升级方式：

```bash
brew update
brew upgrade --cask ima-copilot
brew upgrade --cask deepseek-pake
```

## 目录结构

```
Casks/ima-copilot.rb                     # ima.copilot
Casks/deepseek-pake.rb                   # Pake 打包的 DeepSeek
scripts/bump_ima.py                      # 更新 ima-copilot
scripts/bump_deepseek.py                 # 更新 deepseek-pake
.github/workflows/ima-autobump.yml       # ima：每 6 小时
.github/workflows/deepseek-autobump.yml  # DeepSeek：每 6 小时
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
8. 手动改版本时，先跑对应脚本，正常情况下不要手写 hash。

## 常用命令

本地检查是否有新版本（已是最新时不会下载 DMG）：

```bash
python3 scripts/bump_ima.py
python3 scripts/bump_deepseek.py
```

校验 cask 能正常解析（不安装）：

```bash
TAPDIR="$(brew --repository)/Library/Taps/local/homebrew-apps-test"
rm -rf "$TAPDIR"
mkdir -p "$TAPDIR/Casks"
cp Casks/*.rb "$TAPDIR/Casks/"

for cask in ima-copilot deepseek-pake; do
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
brew list --cask --versions ima-copilot deepseek-pake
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

两个 workflow 失败时都会创建或更新 GitHub Issue，附上 Actions 运行链接；GitHub 默认失败通知仍会发给仓库 owner。

Workflow 权限：`contents: write`、`issues: write`。

## 修改脚本的约定

- 只用 Python 标准库，不要引入依赖。
- 下载必须流式写临时文件，不要一次性读入内存。
- 先比较版本，版本没变就退出，避免每 6 小时下载 DMG。
- 必须保留 URL 白名单校验。
- ima 脚本保留腾讯 API 的二次 JSON 解析。
- DeepSeek 脚本必须确认最新 release 里存在 `DeepSeek.dmg`，缺失时失败而不是写坏 URL。
- 修改后用 mock 数据测试版本解析和 cask 改写，不要直接用真实 DMG 做单元测试。
- 失败时用非零退出码，让 workflow 进入失败通知流程。

## 已知限制

- 腾讯的配置 API 不是公开稳定契约，字段或路径变化会导致 ima 自动更新失败。
- Pake 最新 release 可能缺少 `DeepSeek.dmg`；脚本会失败并创建 Issue。
- GitHub API 有速率限制；workflow 里用 `GITHUB_TOKEN` 提高限额。
- 同版本重传不会被发现（两个脚本都只比较版本号）。
- GitHub 定时任务可能延迟，长期无活动可能被禁用；可手动 Run workflow。
- Homebrew 7+ 必须 `brew trust`，否则报 `Refusing to load cask ... from untrusted tap`。
- 用户如果之前手动安装过 `/Applications/ima.copilot.app` 或 `/Applications/DeepSeek.app`，需要先删除。
- 升级前建议退出对应 App。
- ima DMG 约 366 MB，安装后约 744 MB；DeepSeek DMG 约 12 MB，安装后约 27 MB。

## 给 Agent 的工作约定

- 先读本文件和 `README.md`，再改代码。
- 只做任务需要的改动，不引入新依赖、不重构无关文件。
- 改 cask 后必须跑上面的 cask 校验。
- 改 workflow 后必须跑 YAML 和 `bash -n` 校验。
- 不要提交 token、PAT、SMTP 密码等敏感信息。
- 不要手动修改自动生成的版本号；优先修对应脚本。
- 不要为了“以后可能用到”增加配置项或抽象。
- 如果腾讯或 Pake 接口变化，优先更新 API 路径、`URL_RE` 和 `livecheck`，不要在 cask 里写死过期 URL。
