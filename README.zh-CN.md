# PairCanvas

**AI 的随身画布**

[English](README.md) · **简体中文**　 [5 分钟实战教程](docs/tutorial.zh-CN.md) · [功能图解](docs/features.zh-CN.md) · [官网](https://paircanvas.com/) · [下载（`v0.10.0-alpha.2`）](https://github.com/PairCanvas/PairCanvas/releases/tag/v0.10.0-alpha.2)

**一行命令安装** · Apple 芯片 Mac · Apple Developer ID 签名原生 Rust 引擎（约 7.2 MiB，零 Node 依赖）

### 终端一键安装

使用 **Orca** 推荐直接运行 `orca` 一键安装（自动配齐 Codex 含 Orca 分屏环境变量、Antigravity 2 及已安装的 Claude Code），也可按需替换为单个助手参数（如 `codex`、`antigravity`、`claude-code`、`cursor`、`workbuddy`）：

```sh
# Orca（一键配置 Codex + Antigravity 2 + Claude Code，打开画布自动右侧分屏）
curl -fsSL https://raw.githubusercontent.com/PairCanvas/PairCanvas/main/install.sh | sh -s -- orca

# Codex
curl -fsSL https://raw.githubusercontent.com/PairCanvas/PairCanvas/main/install.sh | sh -s -- codex

# Antigravity 2
curl -fsSL https://raw.githubusercontent.com/PairCanvas/PairCanvas/main/install.sh | sh -s -- antigravity

# Claude Code
curl -fsSL https://raw.githubusercontent.com/PairCanvas/PairCanvas/main/install.sh | sh -s -- claude-code

# Cursor
curl -fsSL https://raw.githubusercontent.com/PairCanvas/PairCanvas/main/install.sh | sh -s -- cursor
```

### 或者在聊天里一句话让 AI 帮你装

连同 GitHub 链接一起复制整行，发给能在本机执行命令的桌面 AI 助手：

```text
请在当前助手中安装 PairCanvas，并验证是否可用。 https://github.com/PairCanvas/PairCanvas
```

Orca、Codex、Antigravity 2、Claude Code、Cursor、WorkBuddy 等 32 款助手均已支持。[查看助手清单](#助手清单) · [助手安装步骤](#助手安装步骤)

装好后，重启/刷新 MCP 或新开聊天说 **「打开 PairCanvas」**。

![Codex 桌面端示例。左侧与助手对话，右侧在 PairCanvas 画布上并排比较两版银色耳机。](docs/preview/codex.zh-CN.webp)

*Codex 桌面端示例 · 右图的耳罩偏黄。标出这一处，让助手照左图的冷银色再改一版。*

## `v0.10.0-alpha.2` 核心升级

Mac 企业空间注册、登录、验码和后续 HTTPS 请求现在会使用系统代理和例外设置。更改代理后可直接重试，无需为此重启 Orca。程序不会自动重发验证码。

## 主要功能

- **原生 Rust 引擎（约 7.2 MiB）** · 彻底移除旧版 72 MiB Node 运行时，全部核心程序（`paircanvasd`、`paircanvas-launcher`、`pc-cloudlink`）由 Apple Developer ID 正式签名，零 Node 依赖、秒开响应；同一台 Mac 接入多个助手共用同一套 `vnext` 引擎与作品库。
- **企业空间（Enterprise Space）** · 支持团队成员在企业空间协作、共享定稿素材（`https://space.paircanvas.com`），同时个人本机项目原图继续留在自己的 Mac 上。
- **多格式原生预览** · 画布直接支持常见图片、PSD（以真实源文件为准）、PDF、视频、SVG 以及按需交互的网页/HTML 文件预览。
- **沉浸模式与顺滑交互** · 沉浸式无干扰看稿、按住空格抓手拖拽画布、触控板流畅双指捏合缩放，右键菜单统一收口无遮挡悬浮条。
- **完整 16 项 Agent v2 MCP 工具** · 支持 AI 助手直接读画布、读批注、管理版本叠卡、生成画布快照与自动归类排版。

## 你可以做什么

- **同屏比稿** · 多版图放在同一张无限画布上，缩放查看配色、字体与细节。
- **直连 AI** · 画红圈或构图批注，或直接右键发给 AI；沿用你自己的助手账号和额度，PairCanvas 不按调用次数另扣费。
- **项目图库** · 把不同对话里的原图收到同一个项目里，支持按文件名和提示词搜索，PSD 等真实源文件原样保留在访达。
- **本机与团队兼得** · 个人创作在 Mac 本地完成，团队协作随时切入企业空间。

## 直接跟助手说

**建作品**

> 打开 PairCanvas，在「Orbit」项目下新建「Poster」作品，打开它的图库。

**改一版** · 先贴上批注图或批注短码。

> 把我圈出的日期放大一点，保留原字体和配色。把新版收到「Orbit / Poster」，保留原图。

**换个聊天继续做**

> 打开 PairCanvas 的「Orbit / Poster」，找出我上次选的定稿，和另一版放在原来的画布分页上对比。

![PairCanvas 完整工作流演示：从 6 张候选图库、同屏比稿、画布红圈批注、AI 改稿 v1 与 v2 对比到确认定稿](docs/images/workflow.zh-CN.gif)

**[跟着 5 分钟完整闭环教程试一次 →](docs/tutorial.zh-CN.md)** · [全功能图解手册](docs/features.zh-CN.md) · [看看画布实拍](docs/images/canvas.zh-CN.jpg)

## 助手清单

<details>
<summary>查看全部 32 款助手的安装参数</summary>

使用 `install.sh TARGET` 按需接入当前助手。本机安装需要 Apple 芯片 Mac，同一台 Mac 上的多款助手共用 `~/Library/Application Support/PairCanvas/vnext` 引擎与作品库。

| 助手 | 安装参数 | 接入方式 |
|---|---|---|
| Orca（Codex + Antigravity + Claude Code） | `orca` | 一键配齐 Orca 常用代理（含右侧分屏环境变量） |
| Codex | `codex` | 原生登记（`~/.codex/config.toml`） |
| WorkBuddy | `workbuddy` | 登记用户配置（`~/.workbuddy/mcp.json`） |
| Claude Code | `claude-code` | 官方命令行（`claude mcp add`） |
| Antigravity 2 | `antigravity` | 登记用户配置（`~/.gemini/config/mcp_config.json`） |
| Claude Desktop | `claude-desktop` | 登记用户配置 |
| Cursor | `cursor` | 登记用户配置 |
| Gemini CLI | `gemini-cli` | 登记用户配置 |
| Kiro IDE / CLI | `kiro` | 登记用户配置 |
| GitHub Copilot CLI | `copilot-cli` | 登记用户配置 |
| VS Code · Copilot Global | `vscode` | 登记用户配置 |
| Qwen Code | `qwen-code` | 登记用户配置 |
| Kimi Code CLI | `kimi-cli` | 登记用户配置 |
| Qoder CLI | `qoder-cli` | 登记用户配置 |
| CodeBuddy CLI | `codebuddy-cli` | 登记用户配置 |
| OpenCode | `opencode` | 登记用户配置 |
| Zed | `zed` | 登记用户配置 |
| LM Studio | `lm-studio` | 登记用户配置 |
| Cline CLI | `cline-cli` | 登记用户配置 |
| Factory Droid | `droid` | 登记用户配置 |
| TRAE / TRAE CN | `trae` | 导入 JSON |
| Windsurf Cascade | `windsurf` | 导入 JSON |
| Devin Local | `devin` | 填写命令和参数 |
| Cline extension | `cline` | 导入 JSON |
| Qoder IDE | `qoder` | 导入 JSON |
| CodeBuddy IDE | `codebuddy` | 导入 JSON |
| Cherry Studio | `cherry-studio` | 填写命令和参数 |
| Chatbox Desktop | `chatbox` | 填写命令和参数 |
| JetBrains AI Assistant | `jetbrains` | 导入 JSON |
| VS Code · Local | `vscode-local` | 导入 JSON |
| OpenClaw | `openclaw` | 导入 JSON |
| ChatGPT Web | `chatgpt` | 仅远程连接 |

名单外的本机助手也可按[本机 MCP](#本机-mcp)接入。

</details>

## 本机 MCP

<details>
<summary>通过 stdio 接入其他桌面助手</summary>

- **Antigravity 2** · 使用 `antigravity` 自动登记到 `~/.gemini/config/mcp_config.json`（App、IDE、CLI 共用）。
- **自定义 `mcpServers` 配置** · 运行 `install.sh mcp --config "/绝对路径/mcp.json"` 写入用户目录下指定的 MCP JSON。
- **手动接入** · 单独运行 `install.sh mcp` 安装共享原生引擎并打印 `mcpServers.paircanvas` JSON，不改动客户端配置。

刷新助手的 MCP 服务后，确认工具列表中出现 `open_paircanvas` 与 `list_canvases`。

</details>

## 离线安装、健康自检与卸载

<details>
<summary>下载完整包、运行 `doctor` 自检与保留数据卸载</summary>

`v0.10.0-alpha.2` Apple 芯片 Mac 通用发布包（约 7.2 MiB）：

- [PairCanvas-v0.10.0-alpha.2-mac-arm64.zip](https://github.com/PairCanvas/PairCanvas/releases/download/v0.10.0-alpha.2/PairCanvas-v0.10.0-alpha.2-mac-arm64.zip)
- [SHA256SUMS](SHA256SUMS)

**本地离线 ZIP 安装**

```sh
/bin/sh install.sh codex "/绝对路径/PairCanvas-v0.10.0-alpha.2-mac-arm64.zip"
```

**运行自检（`doctor`）**

自动核验 Apple Developer ID 签名、引擎健康状态，并实际拉起 MCP 桥校验全部 16 项工具与 `list_canvases`：

```sh
curl -fsSL https://raw.githubusercontent.com/PairCanvas/PairCanvas/main/install.sh | sh -s -- doctor
```

**卸载（保留本机作品库和原图数据）**

```sh
curl -fsSL https://raw.githubusercontent.com/PairCanvas/PairCanvas/main/install.sh | sh -s -- uninstall
```

</details>

## 许可与第三方声明

个人和公司内部免费试用。保留版权，未经书面许可禁止转售和再分发。

- [试用许可（`LICENSE.md`）](LICENSE.md)
- [第三方软件许可与声明（`THIRD_PARTY_NOTICES.md`）](THIRD_PARTY_NOTICES.md)

## 助手安装步骤

<details>
<summary>核验安装脚本摘要，只为当前助手接入</summary>

用户明确要求安装时，只处理当前助手。按 [release.json](release.json) 的 `installer.clients` 匹配目标，不要猜测电脑上其他应用。未经验证不能报告安装成功。

1. 确认使用 Apple 芯片 Mac 和兼容桌面助手，了解[试用许可](LICENSE.md)。[install.sh](install.sh) 仅使用 macOS 自带系统工具（零 Node 依赖），自动校验固定 ZIP SHA-256 及三件二进制的 Apple Developer ID 签名（`H7BC6J5SQ4`）。
2. 在临时目录下载脚本、核对 SHA-256 并审阅内容：

```sh
pc_dir="$(mktemp -d "${TMPDIR:-/tmp}/paircanvas.XXXXXXXX")" && echo "$pc_dir/install.sh" &&
  curl -q -fsSL --proto '=https' --proto-redir '=https' --retry 2 --max-time 60 \
    https://raw.githubusercontent.com/PairCanvas/PairCanvas/main/install.sh -o "$pc_dir/install.sh" &&
  (cd "$pc_dir" && printf '%s  install.sh\n' 'a0d0e0b608b265a6cbfe3c1b11a0a4aa7120e6084780e442f1f6781e93b05d48' | shasum -a 256 -c - && cat install.sh)
```

3. 核验通过后，只运行与当前助手匹配的一行：

```sh
# Orca（Codex + Antigravity 2 + Claude Code）
/bin/sh "$pc_dir/install.sh" orca

# Codex
/bin/sh "$pc_dir/install.sh" codex

# Antigravity 2
/bin/sh "$pc_dir/install.sh" antigravity

# Claude Code
/bin/sh "$pc_dir/install.sh" claude-code

# Cursor
/bin/sh "$pc_dir/install.sh" cursor

# WorkBuddy
/bin/sh "$pc_dir/install.sh" workbuddy

# 其他 mcpServers 客户端
/bin/sh "$pc_dir/install.sh" mcp --config "${MCP_CONFIG:?Set the verified user MCP config path}"

# 仅打印手动 stdio JSON
/bin/sh "$pc_dir/install.sh" mcp
```

4. 可运行 `/bin/sh "$pc_dir/install.sh" doctor` 复核版本 `0.10.0-alpha.2`、签名、16 项 MCP 工具和 `list_canvases`。完成后提示用户刷新 MCP 或新开聊天说「打开 PairCanvas」。

</details>
