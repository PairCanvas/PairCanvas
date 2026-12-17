# PairCanvas

[English](README.md) · **简体中文**　 | 　[上手教程](docs/tutorial.zh-CN.md) · [下载插件](https://github.com/Shengxiang-cn/PairCanvas-Plugins/releases/tag/v0.9.4-preview.4) · [试用许可](LICENSE.md)

**AI 的随身画布**

把几版设计放在一起看，圈出想改的细节，发回给 AI。原图和定稿按项目保存在自己的 Mac 上。

**桌面 AI 助手** · Apple 芯片 Mac · 免注册

## 发一句话，让助手安装

把下面这句话发给你要用的桌面助手。助手需要能执行本机命令。Codex 和 WorkBuddy 有原生插件，其他支持本机 stdio 服务的助手可通过 [MCP 接入](#本机-mcp)。

```text
请在当前助手中安装 PairCanvas，并验证是否可用。 https://github.com/Shengxiang-cn/PairCanvas-Plugins
```

助手确认安装并启用后，新开聊天说 **「打开 PairCanvas」**。第一次打开时，在 Mac 系统窗口选一个专用文件夹。试用版暂不支持更换项目库根目录。授权后，当前助手可读写**整个试用库**。建议先用下面的练习图体验。

**[跟着两张海报做一次比稿 →](docs/tutorial.zh-CN.md)**　在工具栏选择 **中文** 或 **EN**，可以随时切换。附原图与操作实拍。

![在 PairCanvas 画布上并排比较蓝色与橙色两版 Orbit 海报](docs/images/canvas.zh-CN.jpg)

## 可以做什么

| 你想做的事 | 在 PairCanvas 里怎么做 |
| --- | --- |
| 收齐散落在聊天里的图 | 把原图拖入或粘贴到同一个作品图库，也可以接入试用库里的已有文件夹。 |
| 从多版设计里选出候选 | 勾选几张图，放到同一页画布上比较。 |
| 让助手看懂具体改哪里 | 圈出细节，复制批注图，粘贴到聊天里说出修改要求。 |
| 把定稿单独留好 | 在图库确认定稿，到访达里找到单独保存的副本。原图仍然保留。 |

[图文教程](docs/tutorial.zh-CN.md) · [手动安装](#手动安装) · [常见问题](#常见问题)

## 助手安装步骤

已收到安装请求时，默认只处理当前助手。根据当前应用选用原生插件或本机 MCP。不要根据电脑上安装了哪些应用猜测目标。只在意图或目标不明时询问。普通网页聊天无法操作本机时，请说明如何把上面的短句发给桌面端。安装未经验证不能报告成功。

<details>
<summary>核验脚本、选择一个助手并检查安装结果</summary>

1. 确认使用 Apple 芯片 Mac 和兼容的桌面助手，了解[试用许可](LICENSE.md)。[安装脚本](install.sh)使用当前用户权限，按固定 SHA-256 校验完整包，通过原生插件管理器登记或输出本机 MCP 配置。无需另装 Node 或 Git，不需要管理员权限或后台自启。
2. 在独立临时目录下载脚本，核对摘要、审阅内容。已有仓库副本时也可用同一摘要核验根目录的脚本。

```sh
pc_dir="$(mktemp -d "${TMPDIR:-/tmp}/paircanvas.XXXXXXXX")" && echo "$pc_dir/install.sh" &&
  curl -q -fsSL --proto '=https' --proto-redir '=https' --retry 2 --max-time 60 \
    https://raw.githubusercontent.com/Shengxiang-cn/PairCanvas-Plugins/main/install.sh -o "$pc_dir/install.sh" &&
  (cd "$pc_dir" && printf '%s  install.sh\n' 'e8ec4412fa2700acbc08d1e5d57c66f4665c5a531a1e30d867402965dd6c0857' | shasum -a 256 -c - && cat install.sh)
```

3. 核对成功后在同一 shell **只运行对应的一行**。若每次执行均为独立会话，请改用上一步打印的脚本绝对路径。

**Codex**

```sh
/bin/sh "$pc_dir/install.sh" codex
```

**WorkBuddy**

```sh
/bin/sh "$pc_dir/install.sh" workbuddy
```

**其他支持本机 MCP 的桌面助手**

```sh
/bin/sh "$pc_dir/install.sh" mcp
```

按下方[本机 MCP](#本机-mcp)步骤完成接入。不要同时安装原生插件。

4. 核对退出码、启用版本和启动检查。安装器只列出工具，确认有 `open_paircanvas`，不打开图库。已有其他来源、旧版或停用记录时保留原配置。系统和助手授权由用户决定。试用包尚未完成 Apple 公证，遇到系统拦截请停下。
5. 确认启用后，请用户新开聊天说「打开 PairCanvas」。仅在用户要求打开且工具加载后调用 `open_paircanvas`。安装时不代选目录、不导入图片、不操作已有作品。

</details>

**从旧版升级**　先保存作品，断开所有助手的旧连接。通过原安装来源更新到 `0.9.4-preview.4`，重启助手并在插件面板核对版本。若使用解压包，请在插件管理器中切换到新版来源。保留原项目文件夹和索引。

## 本机 MCP

1. 按上方步骤核验安装脚本并运行 `mcp` 命令。它从 Codex 完整包取用共用运行组件，不要求安装 Codex，不会改写任何助手设置。离线安装可在命令末尾加上这份 ZIP 的绝对路径。
2. 在当前助手的 MCP 设置中新增名为 `paircanvas` 的本机服务，选择 `stdio`，将输出的 `mcpServers.paircanvas` 中的 `command` 和 `args` 分别填入命令和参数，保留参数顺序和路径空格。支持 JSON 的客户端可按其格式合并这一项。保留其他配置。遇到同名项先核对来源，勿覆盖。
3. 重新加载助手，确认它能列出 `open_paircanvas`。安装器的启动自检通过仅表示本机组件就绪。无法代为配置或验证时，告诉用户还需完成哪一步。只支持远程网址的助手无法使用这条路径。
4. 升级时退出旧连接，用新版脚本生成配置，核对后仅更新该服务的命令和参数。移除时只在助手中删除该服务，保留项目文件夹。

## 手动安装

按所用助手下载**一份完整 ZIP**，约 72 MiB。GitHub 自动生成的 Source code 压缩包不含运行环境。

[Codex 完整包](https://github.com/Shengxiang-cn/PairCanvas-Plugins/releases/download/v0.9.4-preview.4/PairCanvas-codex-0.9.4-preview.4-mac-arm64.zip) · [WorkBuddy 完整包](https://github.com/Shengxiang-cn/PairCanvas-Plugins/releases/download/v0.9.4-preview.4/PairCanvas-workbuddy-0.9.4-preview.4-mac-arm64.zip) · [SHA256SUMS](SHA256SUMS)

- **已有完整包**　按上文核验脚本，将带引号的 ZIP 绝对路径作为第二个参数，例如 `/bin/sh "$pc_dir/install.sh" codex "/完整路径/codex.zip"`。脚本仍会校验包。
- **用插件管理器安装**　用 `shasum -a 256 "/完整路径/文件.zip"` 对照对应的校验值。解压到保留位置。助手支持本地市场时，添加解压后的文件夹并安装 `paircanvas-studio`。请保留该目录。
- **从 GitHub 添加市场**　市场地址为 `https://github.com/Shengxiang-cn/PairCanvas-Plugins.git`。在 WorkBuddy 的「插件」点左上角加号，或使用 Codex 的插件管理命令。只需添加一次，选择 `paircanvas-studio@paircanvas-preview`。首次加载会下载并校验运行包。网络慢时建议用完整包。普通 ChatGPT 网页聊天尚未通过本机安装验证。

## 常见问题

| 看到的提示 | 怎么处理 |
| --- | --- |
| `installed and enabled`（已确认安装并启用） | 新开聊天说「打开 PairCanvas」。插件版本是 `0.9.4-preview.4`，内含画布引擎显示 `independent-design-canvas 0.9.4-preview.4`。 |
| `Resuming from GitHub`（正在从 GitHub 续传） | 等待下载完成。中断后可重试同一命令，或传入已下载的完整包。 |
| `SHA-256 mismatch`（SHA-256 不符） | 先停下，重新下载对应的 ZIP 并核对校验值。 |
| 同名市场、插件停用或系统拦截 | 保留原设置，核对插件面板和具体提示。不要关闭系统安全保护。 |

## 图片与试用范围

PairCanvas 不会自动把本机项目上传到官网或公司空间。每个助手连接单独授权。助手读取的内容可能由模型服务处理，请先用无敏感信息的图片。

最后一个插件连接断开后，本机工作台退出。在助手中禁用或移除插件后，原件、本地索引和下载文件仍保留。用脚本安装时，请保留 `~/Library/Application Support/PairCanvas/Installers/` 中正在使用的市场目录。试用版暂不跟踪外部改名，不支持跨设备恢复。

个人和公司内部免费试用，保留版权。未经书面许可禁止转售和再分发。详见[试用许可](LICENSE.md)。[反馈问题](https://github.com/Shengxiang-cn/PairCanvas-Plugins/issues)时请附助手版本、macOS 版本和复现步骤，勿提交私人图片、凭据或账号信息。
