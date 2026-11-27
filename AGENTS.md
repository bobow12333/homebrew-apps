# AGENTS.md

## 项目定位

这是腾讯 **ima.copilot** 的第三方 Homebrew Tap，仓库名 `homebrew-apps`，GitHub 用户 `bobow12333`。

用户安装方式：

```bash
brew tap bobow12333/apps
brew trust --cask bobow12333/apps/ima-copilot
brew install --cask ima-copilot
```

升级方式：

```bash
brew update
brew upgrade --cask ima-copilot
```

## 目录结构

```
Casks/ima-copilot.rb              # 唯一的 cask
scripts/bump.py                   # 自动更新脚本
.github/workflows/autobump.yml    # 每 6 小时检查更新
README.md                         # 用户文档
```

## 关键事实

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

## 修改 cask 的硬性规则

1. `version`、`sha256`、`url` 必须一起更新。
2. 不要改成 `version :latest`。
3. 不要加 `auto_updates true`。
   这两种都会导致普通 `brew upgrade` 跳过该 cask。
4. 不要用 `sha256 :no_check`。
5. macOS 依赖写成：
   ```ruby
   depends_on macos: :monterey
   ```
   不要用字符串比较写法 `">= :monterey"`，Homebrew 7 会警告。
6. `livecheck` 里 API 返回的 `value` 是 **JSON 字符串**，需要二次 `JSON.parse`。
7. 手动改版本时，先跑 `python3 scripts/bump.py`，正常情况下应该由脚本更新，不要手写 hash。

## 常用命令

本地检查是否有新版本（已是最新时不会下载 DMG）：

```bash
python3 scripts/bump.py
```

校验 cask 能正常解析（不安装）：

```bash
TAPDIR="$(brew --repository)/Library/Taps/local/homebrew-apps-test"
rm -rf "$TAPDIR"
mkdir -p "$TAPDIR/Casks"
cp Casks/ima-copilot.rb "$TAPDIR/Casks/"

brew trust --cask local/apps-test/ima-copilot
brew info --json=v2 --cask local/apps-test/ima-copilot

brew untap local/apps-test
brew untrust --cask local/apps-test/ima-copilot
```

校验 workflow：

```bash
ruby -ryaml -e 'YAML.load_file(".github/workflows/autobump.yml"); puts "yaml ok"'

ruby -ryaml -e '
y = YAML.load_file(".github/workflows/autobump.yml")
y["jobs"]["bump"]["steps"].each_with_index do |s, i|
  next unless s["run"]
  File.write("/tmp/step#{i}.sh", s["run"])
end
'
for f in /tmp/step*.sh; do bash -n "$f" || exit 1; done
rm -f /tmp/step*.sh
```

安装测试（会写入 `/Applications`，只在确认需要时执行）：

```bash
brew install --cask ima-copilot
brew list --cask --versions ima-copilot
```

## 自动更新流程

`.github/workflows/autobump.yml`：

1. 每 6 小时运行一次，也支持手动 `workflow_dispatch`。
2. 执行 `scripts/bump.py`。
3. 版本变化时下载 DMG、计算 SHA256、修改 cask。
4. 有 diff 才 commit + push。
5. 失败时创建或更新一个 GitHub Issue，附上 Actions 运行链接；GitHub 默认失败通知仍会发给仓库 owner。

Workflow 权限：`contents: write`、`issues: write`。

## 修改 `scripts/bump.py` 的约定

- 只用 Python 标准库，不要引入依赖。
- 下载必须流式写临时文件，不要一次性读入内存。
- 先比较版本，版本没变就退出，避免每 6 小时下载 366 MB。
- 必须保留 URL 白名单校验。
- 修改后用 mock 数据测试版本解析和 cask 改写，不要直接用真实 366 MB DMG 做单元测试。
- 失败时用非零退出码，让 workflow 进入失败通知流程。

## 已知限制

- 腾讯的配置 API 不是公开稳定契约，字段或路径变化会导致自动更新失败。
- 同版本重传不会被发现（脚本只比较版本号）。
- GitHub 定时任务可能延迟，长期无活动可能被禁用；可手动 Run workflow。
- Homebrew 7+ 必须 `brew trust`，否则报 `Refusing to load cask ... from untrusted tap`。
- 用户如果之前手动安装过 `/Applications/ima.copilot.app`，需要先删除。
- 升级前建议退出 ima。
- DMG 约 366 MB，安装后约 744 MB。

## 给 Agent 的工作约定

- 先读本文件和 `README.md`，再改代码。
- 只做任务需要的改动，不引入新依赖、不重构无关文件。
- 改 cask 后必须跑上面的 cask 校验。
- 改 workflow 后必须跑 YAML 和 `bash -n` 校验。
- 不要提交 token、PAT、SMTP 密码等敏感信息。
- 不要手动修改自动生成的版本号；优先修 `scripts/bump.py`。
- 不要为了“以后可能用到”增加配置项或抽象。
- 如果腾讯接口变化，优先更新 API 路径、`URL_RE` 和 `livecheck`，不要在 cask 里写死过期 URL。
