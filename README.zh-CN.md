# PairCanvas

[English](README.md) · **简体中文**　 | 　[上手教程](docs/tutorial.zh-CN.md) · [下载插件](https://github.com/Shengxiang-cn/PairCanvas-Plugins/releases/tag/v0.9.4-preview.3) · [试用许可](LICENSE.md)

**AI 的随身画布**

把几版设计放在一起看，圈出想改的细节，发回给 AI。原图和定稿按项目保存在自己的 Mac 上。

**Codex 或 WorkBuddy 桌面端** · Apple 芯片 Mac · 免注册

## 发一句话，让助手安装

把下面这句话发给你要用的桌面助手。助手需要能在本机执行命令。

```text
请帮我在当前助手安装 PairCanvas。https://github.com/Shengxiang-cn/PairCanvas-Plugins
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

只收到网址或安装目标不明确时，先确认用户意图和目标助手。用户已明确要求时，只安装到指定的助手。普通网页聊天无法操作本机时，请说明如何把上面的短句发给桌面端。安装未经验证不能报告成功。

<details>
<summary>核验脚本、选择一个助手并检查安装结果</summary>

1. 确认使用 Apple 芯片 Mac、Codex 或 WorkBuddy 桌面端，了解[试用许可](LICENSE.md)。[安装脚本](install.sh)使用当前用户权限，按固定 SHA-256 校验完整包，调用助手自带的插件管理器登记。无需另装 Node 或 Git，不需要管理员权限或后台自启。
2. 在独立临时目录下载脚本，核对摘要、审阅内容。已有仓库副本时也可用同一摘要核验根目录的脚本。

```sh
pc_dir="$(mktemp -d "${TMPDIR:-/tmp}/paircanvas.XXXXXXXX")" && echo "$pc_dir/install.sh" &&
  curl -q -fsSL --proto '=https' --proto-redir '=https' --retry 2 --max-time 60 \
    https://raw.githubusercontent.com/Shengxiang-cn/PairCanvas-Plugins/main/install.sh -o "$pc_dir/install.sh" &&
  (cd "$pc_dir" && printf '%s  install.sh\n' '3ff279be156d3971d4d6d8794c74edb36729c99e02a4120df09ec5110559ad99' | shasum -a 256 -c - && cat install.sh)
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

4. 核对退出码、启用版本和插件启动检查。安装器只列出工具，确认有 `open_paircanvas`，不打开图库。已有其他来源、旧版或停用记录时保留原配置。系统和助手授权由用户决定。试用包尚未完成 Apple 公证，遇到系统拦截请停下。
5. 确认启用后，请用户新开聊天说「打开 PairCanvas」。仅在用户要求打开且工具加载后调用 `open_paircanvas`。安装时不代选目录、不导入图片、不操作已有作品。

</details>

**从旧版升级**　先保存作品，断开两个助手的旧连接。通过原安装来源更新到 `0.9.4-preview.3`，重启助手并在插件面板核对版本。若使用解压包，请在插件管理器中切换到新版来源。保留原项目文件夹和索引。

## 手动安装

按所用助手下载**一份完整 ZIP**，约 72 MiB。GitHub 自动生成的 Source code 压缩包不含运行环境。

[Codex 完整包](https://github.com/Shengxiang-cn/PairCanvas-Plugins/releases/download/v0.9.4-preview.3/PairCanvas-codex-0.9.4-preview.3-mac-arm64.zip) · [WorkBuddy 完整包](https://github.com/Shengxiang-cn/PairCanvas-Plugins/releases/download/v0.9.4-preview.3/PairCanvas-workbuddy-0.9.4-preview.3-mac-arm64.zip) · [SHA256SUMS](SHA256SUMS)

- **已有完整包**　按上文核验脚本，将带引号的 ZIP 绝对路径作为第二个参数，例如 `/bin/sh "$pc_dir/install.sh" codex "/完整路径/codex.zip"`。脚本仍会校验包。
- **用插件管理器安装**　用 `shasum -a 256 "/完整路径/文件.zip"` 对照对应的校验值。解压到保留位置。助手支持本地市场时，添加解压后的文件夹并安装 `paircanvas-studio`。请保留该目录。
- **从 GitHub 添加市场**　市场地址为 `https://github.com/Shengxiang-cn/PairCanvas-Plugins.git`。在 WorkBuddy 的「插件」点左上角加号，或使用 Codex 的插件管理命令。只需添加一次，选择 `paircanvas-studio@paircanvas-preview`。首次加载会下载并校验运行包。网络慢时建议用完整包。普通 ChatGPT 网页聊天尚未通过本机安装验证。

## 常见问题

| 看到的提示 | 怎么处理 |
| --- | --- |
| `installed and enabled`（已确认安装并启用） | 新开聊天说「打开 PairCanvas」。插件版本是 `0.9.4-preview.3`，内含画布引擎显示 `independent-design-canvas 0.9.4-preview.3`。 |
| `Resuming from GitHub`（正在从 GitHub 续传） | 等待下载完成。中断后可重试同一命令，或传入已下载的完整包。 |
| `SHA-256 mismatch`（SHA-256 不符） | 先停下，重新下载对应的 ZIP 并核对校验值。 |
| 同名市场、插件停用或系统拦截 | 保留原设置，核对插件面板和具体提示。不要关闭系统安全保护。 |

## 图片与试用范围

PairCanvas 不会自动把本机项目上传到官网或公司空间。每个助手连接单独授权。助手读取的内容可能由模型服务处理，请先用无敏感信息的图片。

最后一个插件连接断开后，本机工作台退出。在助手中禁用或移除插件后，原件、本地索引和下载文件仍保留。用脚本安装时，请保留 `~/Library/Application Support/PairCanvas/Installers/` 中正在使用的市场目录。试用版暂不跟踪外部改名，不支持跨设备恢复。

个人和公司内部免费试用，保留版权。未经书面许可禁止转售和再分发。详见[试用许可](LICENSE.md)。[反馈问题](https://github.com/Shengxiang-cn/PairCanvas-Plugins/issues)时请附助手版本、macOS 版本和复现步骤，勿提交私人图片、凭据或账号信息。
