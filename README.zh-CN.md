# PairCanvas

**AI 的随身画布**

[English](README.md) · **简体中文**　 [图文教程](docs/tutorial.zh-CN.md) · [官网](https://paircanvas.com/) · [下载](https://github.com/Shengxiang-cn/PairCanvas-Plugins/releases/tag/v0.9.4-preview.4)

**一句话安装** · Apple 芯片 Mac · 插件免注册

连同 GitHub 链接一起复制整行，发给能在本机执行命令的桌面 AI 助手。

```text
请在当前助手中安装 PairCanvas，并验证是否可用。 https://github.com/Shengxiang-cn/PairCanvas-Plugins
```

Codex、WorkBuddy、Antigravity 2 和其他支持本机 stdio MCP 的助手都用这一句。[助手安装步骤](#助手安装步骤)

装好后，新开聊天说 **「打开 PairCanvas」**。首次打开时，按 Mac 提示[选择项目文件夹](docs/tutorial.zh-CN.md)。

![Codex 桌面端示例。左侧与助手对话，右侧在 PairCanvas 画布上并排比较两版银色耳机。](docs/preview/codex.zh-CN.webp)

*Codex 桌面端示例 · 右图的耳罩偏黄。标出这一处，让助手照左图的冷银色再改一版。*

## 你可以做什么

- **同屏比稿** · 几版图放在同一张画布上，放大看配色、字体和细节。
- **直连 AI** · 圈出想改的地方，把批注图贴回聊天。沿用助手的账号和额度，PairCanvas 不按调用次数另扣积分。
- **项目图库** · 把不同对话里的图收到一个作品里。按文件名或已保存的提示词找图，定稿另存一份，原图留在访达。
- **本机与网页** · 个人创作时把原图留在 Mac 上。需要团队共享时，到网页版发布审核过的素材。

## 直接跟助手说

**建作品**

> 打开 PairCanvas，在「Orbit」项目下新建「Poster」作品，打开它的图库。

**改一版** · 先贴上批注图。

> 把我圈出的日期放大一点，保留原字体和配色。把新版收到「Orbit / Poster」，保留原图。

**换个聊天继续做**

> 打开 PairCanvas 的「Orbit / Poster」，找出我上次选的定稿，和另一版放在原来的画布分页上对比。

**[用两张演出海报试一次 →](docs/tutorial.zh-CN.md)** · [看看画布效果](docs/images/canvas.zh-CN.jpg)

## 选哪个入口

**在 Mac 上创作** · Codex 和 WorkBuddy 有原生插件。能启动本机 stdio 服务的其他桌面助手可通过[本机 MCP](#本机-mcp)接入。请选专用文件夹，试用版暂时不能更换根目录。每次连接都需你确认，授权后当前助手可读写**整个插件项目库**。

**在浏览器里用** · [登录 PairCanvas 网页版](https://paircanvas.com/app)，免安装，也可以进入公司空间共享素材。没有 Apple 芯片 Mac 也可以使用。仅能访问网页的聊天无法在电脑上安装插件。本机确认定稿不会自动发布到公司空间。

## 本机 MCP

<details>
<summary>通过 stdio 接入其他桌面助手</summary>

先按[助手安装步骤](#助手安装步骤)核验脚本。两个 ZIP 共用同一套本机引擎。MCP 模式从 Codex 包取用引擎，不要求安装 Codex，无需把 `start.sh` 填进助手。

- **Antigravity 2** · 用 `antigravity` 自动登记到 `~/.gemini/config/mcp_config.json`。桌面端、IDE 与 CLI 共用这份用户配置。如使用其他配置文件，请先在 MCP Servers 中核对路径。
- **其他助手** · 已确认当前助手使用 `mcpServers` 格式，可用 `mcp --config` 指定它的用户配置。仅支持用户目录下已有文件夹内的标准 JSON 文件，文件名须含 `mcp` 或为 `claude_desktop_config.json`。已存在的非空配置须有 `mcpServers` 字段。路径不明或格式不同，用下一种方式。
- **手动接入** · 单独运行 `mcp` 仅输出配置。通过当前助手自己的 MCP 设置或命令行添加名为 `paircanvas` 的本机 `stdio` 服务。分别填入 `mcpServers.paircanvas` 中的 `command` 与 `args`，保留路径空格和参数顺序。仅支持远程网址的客户端可另用[网页版](https://paircanvas.com/app)。

刷新助手的 MCP 服务，确认工具列表出现 `open_paircanvas`。Antigravity 在 **Customizations → Installed → MCP Servers** 查看服务，可单独重启 `paircanvas`。安装器自检通过只表示服务能启动。

升级前先断开该服务，用新脚本的 `mcp` 模式生成配置，核对来源后仅更新这条服务的命令和参数。移除时，只删除这条服务。不要删除项目文件夹。

</details>

## 手动安装

<details>
<summary>下载完整包、离线安装或使用插件管理器</summary>

选择一份 `0.9.4-preview.4` 完整包，约 72 MiB。GitHub 自动生成的 Source code 压缩包不含运行环境。

[Codex 或本机 MCP](https://github.com/Shengxiang-cn/PairCanvas-Plugins/releases/download/v0.9.4-preview.4/PairCanvas-codex-0.9.4-preview.4-mac-arm64.zip) · [WorkBuddy](https://github.com/Shengxiang-cn/PairCanvas-Plugins/releases/download/v0.9.4-preview.4/PairCanvas-workbuddy-0.9.4-preview.4-mac-arm64.zip) · [SHA256SUMS](SHA256SUMS)

- **已有 ZIP** · 按下方步骤核验 [install.sh](install.sh)，在对应命令后加上用引号括起来的完整路径，例如 `/bin/sh "$pc_dir/install.sh" mcp "/完整路径/codex.zip"`。离线安装请提前保存脚本、校验值和 ZIP。
- **本地市场** · 运行 `shasum -a 256 "/完整路径/文件.zip"` 并对照校验值。确认一致后解压到长期保留的文件夹，在支持本地市场的插件管理器中添加该目录，启用 `paircanvas-studio`。
- **GitHub 市场** · WorkBuddy 点「插件 → ＋」，Codex 使用插件命令行。添加一次 `https://github.com/Shengxiang-cn/PairCanvas-Plugins.git`，选择 `paircanvas-studio@paircanvas-preview`。首次启动会下载并校验运行组件。

</details>

## 常见问题

<details>
<summary>本机文件、隐私、升级和安装提示</summary>

**图片会上传吗？** 插件不会自动上传本机项目。助手读取的内容可能交给模型服务商处理，请先用不含敏感信息的样图。最后一个助手断开后，工作台自动退出。试用版暂不跟踪访达中的外部改名，不支持跨设备恢复。

**如何升级或卸载？** 保存作品，断开所有助手连接，从原渠道更新，重启后确认版本为 `0.9.4-preview.4`。使用解压包时，记得将插件来源切到新版目录。停用或卸载可在助手的插件面板完成，原图和本机索引会保留。通过脚本安装后，请保留 `~/Library/Application Support/PairCanvas/Installers/` 中正在使用的目录。

- `installed and enabled` · 已安装并启用，新开聊天说「打开 PairCanvas」。
- `Resuming from GitHub` · 正在续传，可等待、重试同一命令或使用完整 ZIP。
- `SHA-256 mismatch` · 校验不符，请停止并重新下载匹配的 ZIP。
- 遇到来源冲突、已停用的条目或系统警告时，请保留原设置。试用版尚未完成 Apple 公证，遇 macOS 拦截请停止安装，保留系统安全保护。

[反馈问题](https://github.com/Shengxiang-cn/PairCanvas-Plugins/issues)时请附 macOS 版本、助手版本和复现步骤，勿提交私人图片或凭据。

</details>

个人和公司内部免费试用。保留版权，未经书面许可禁止转售和再分发。[试用许可](LICENSE.md)

## 助手安装步骤

<details>
<summary>核验安装器，只为当前助手接入</summary>

用户明确要求安装时，只处理当前助手。请先读 [release.json](release.json) 中的 `installer`。`assets` 只列出运行包，不能据此判断支持哪些助手。Antigravity 2 可直接用 `antigravity`。优先使用当前助手的原生插件，其他兼容客户端可用本机 MCP。不要根据电脑上安装的其他应用猜测目标。仅在意图或目标不明时询问。无法执行本机命令时，请说明如何在桌面助手中发送上方指令。未经验证不能报告安装成功。

1. 确认使用 Apple 芯片 Mac 和兼容的桌面助手，了解[试用许可](LICENSE.md)。[安装器](install.sh)以当前用户权限运行，按固定摘要核对完整包，无需另装 Node、Git，无需管理员权限或后台自启。
2. 在临时目录下载脚本，核对摘要并审阅内容。已有仓库副本时也用相同摘要核验。

```sh
pc_dir="$(mktemp -d "${TMPDIR:-/tmp}/paircanvas.XXXXXXXX")" && echo "$pc_dir/install.sh" &&
  curl -q -fsSL --proto '=https' --proto-redir '=https' --retry 2 --max-time 60 \
    https://raw.githubusercontent.com/Shengxiang-cn/PairCanvas-Plugins/main/install.sh -o "$pc_dir/install.sh" &&
  (cd "$pc_dir" && printf '%s  install.sh\n' '4d9c11a7f246b1baf26a5be8fe48d544806483b9630e9e04ba9346d3e9cdc404' | shasum -a 256 -c - && cat install.sh)
```

3. 核验通过后，在同一 shell 中**只运行对应的一行**。若分次执行，请改用上一步打印的脚本绝对路径。

**Codex**

```sh
/bin/sh "$pc_dir/install.sh" codex
```

**WorkBuddy**

```sh
/bin/sh "$pc_dir/install.sh" workbuddy
```

**Antigravity 2** · 仅在使用上述共享配置时运行。旧版或自定义路径按下方通用方式接入。

```sh
/bin/sh "$pc_dir/install.sh" antigravity
```

**其他使用 `mcpServers` 的桌面助手** · 先从当前助手确认用户配置的绝对路径，设置 `MCP_CONFIG`。不要猜路径或写入项目仓库。

```sh
/bin/sh "$pc_dir/install.sh" mcp --config "${MCP_CONFIG:?Set the verified user MCP config path}"
```

**其他本机 stdio 助手** · 仅输出配置，再通过当前助手的接口完成登记。

```sh
/bin/sh "$pc_dir/install.sh" mcp
```

**核对结果**

`Registered` 只表示配置已经写入，当前会话未加载工具时应说明还需刷新。检查退出码、版本 `0.9.4-preview.4` 和启动自检。原生插件核对启用状态。其他客户端完成[本机 MCP 设置](#本机-mcp)后，确认助手能列出 `open_paircanvas`。若有未完成的步骤，请明确说明。遇到同名来源冲突、旧版或已停用条目时保留原配置。遇 macOS 拦截请停止。

成功后请用户新开聊天说「打开 PairCanvas」。仅在用户提出打开请求且工具已加载时调用 `open_paircanvas`。安装时不代为授权、选择文件夹、导入图片或改动作品。

</details>
