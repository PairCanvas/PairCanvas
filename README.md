# PairCanvas · AI 的随身画布

在 Codex 或 WorkBuddy 里打开画布，比稿、批注、定稿。原图按项目保存在自己的 Mac 上。Apple 芯片 Mac · 免注册 · 个人和公司内部免费试用。

## 把这句话发给你的桌面助手

```text
请帮我在当前助手安装 PairCanvas。https://github.com/Shengxiang-cn/PairCanvas-Plugins
```

直接分享仓库链接也可以。若只发了链接，请再确认想安装到哪个助手。安装完成后，新开聊天说「打开 PairCanvas」。首次由本人在系统窗口选择专用文件夹，确认是否允许当前助手读写整个试用库。

## 助手安装步骤

1. 用户明确要求安装后，确认当前桌面助手是 Codex 或 WorkBuddy。只收到网址、无法判断目标或仅想了解产品时，先问清意图。普通网页聊天无法操作本机时，向用户说明并提供上面的短句，不要声称安装成功。
2. 确认是 Apple 芯片 Mac，了解[试用许可](LICENSE.md)。[安装脚本](install.sh)使用当前用户权限，从 GitHub Releases 获取约 72 MB 的完整包，校验 SHA-256，交给目标助手自带的插件管理器登记并检查。无需 Git、单独安装 Node、管理员权限或后台自启。不要手动改配置或另加同名市场。
3. 在独立临时目录获取脚本，核对摘要、审阅内容。以下命令适用于 macOS 自带的 shell。已取得本仓库副本时也可直接核验仓库根目录下的脚本。

```sh
pc_dir="$(mktemp -d "${TMPDIR:-/tmp}/paircanvas.XXXXXXXX")" && echo "$pc_dir/install.sh" &&
  curl -q -fsSL --proto '=https' --proto-redir '=https' --retry 2 --max-time 60 \
    https://raw.githubusercontent.com/Shengxiang-cn/PairCanvas-Plugins/main/install.sh -o "$pc_dir/install.sh" &&
  (cd "$pc_dir" && printf '%s  install.sh\n' '83765ae1853e2c16c354aad6d74dc3f5cb99b1266b8a9710f378111baeb39201' | shasum -a 256 -c - && cat install.sh)
```

核对成功后在同一 shell 运行对应的一行。若每次执行均为独立会话，请保留上一步的脚本绝对路径。

**Codex**

```sh
/bin/sh "$pc_dir/install.sh" codex
```

**WorkBuddy**

```sh
/bin/sh "$pc_dir/install.sh" workbuddy
```

4. 以脚本退出码、宿主启用状态和插件启动检查为准。安装器只列出工具，确认有 `open_paircanvas`，不打开图库。已有其他来源、旧版或停用记录时保留原配置。网络过慢或连接中断时脚本会尝试续传。下载仍未完成时可重试同一命令。需要系统或宿主授权时交给用户。试用包尚未完成 Apple 公证，遇到系统拦截请停下，不要关闭安全保护。
5. 确认已启用后，请用户新开聊天说「打开 PairCanvas」。工具加载后才可调用 `open_paircanvas`。请本人选目录、确认权限。安装过程不选择图库、不导入图片、不操作已有作品。

插件版本为 `0.9.4-preview.2`，内含的本机画布引擎在 MCP 中报告 `independent-design-canvas 0.9.3`。

## 手动安装与网络问题

选择 [Codex 完整包](https://github.com/Shengxiang-cn/PairCanvas-Plugins/releases/download/v0.9.4-preview.2/PairCanvas-codex-0.9.4-preview.2-mac-arm64.zip) 或 [WorkBuddy 完整包](https://github.com/Shengxiang-cn/PairCanvas-Plugins/releases/download/v0.9.4-preview.2/PairCanvas-workbuddy-0.9.4-preview.2-mac-arm64.zip)。对照 [SHA256SUMS](SHA256SUMS) 校验，解压到保留位置，按包内 README 将解压目录添加为本地插件市场。完整包装好后无需再次下载。

已下载完整包时，也可把 ZIP 的绝对路径作为安装脚本的第二个参数，仍会校验。脚本将本地市场和安装缓存放在 `~/Library/Application Support/PairCanvas/Installers/`。请保留插件使用中的市场目录。通过宿主的插件面板可禁用或移除插件。

### 从 GitHub 市场安装

市场地址为 `https://github.com/Shengxiang-cn/PairCanvas-Plugins.git`。首次加载会从 [GitHub Releases](https://github.com/Shengxiang-cn/PairCanvas-Plugins/releases/tag/v0.9.4-preview.2) 下载对应的运行包，按固定 SHA-256 校验。网络较慢时可能超过助手的启动时限，建议优先用完整包。如果已添加此市场，请勿重复登记同名市场。

- WorkBuddy 用户可从「插件」左上角的加号添加市场，填入上面的网址，选择 paircanvas-studio 安装。

在 Codex 中也可使用官方 CLI 添加上述地址并选择 `paircanvas-studio@paircanvas-preview`。普通 ChatGPT 聊天尚未通过本机插件安装验证。

## 从第一张图开始

在助手里说「打开 PairCanvas，新建秋季项目的海报作品」。首次选一个专用空文件夹，核对授权对象与目录。把候选图拖入图库，确认定稿后在访达中检查「秋季/海报/在制」和「秋季/海报/定稿」。需要在画布上比较时再选择图片排版。

已有图片可用「接入已有文件夹」选择根目录内的作品文件夹，按需登记本层图片。支持 PNG、JPEG、GIF 和 WebP。关闭前等保存完成。下次从助手重新打开即可继续。

## 数据范围

本次授权覆盖整个试用库。PairCanvas 不自动把项目上传到官网或公司。助手读取的内容可能由所用模型服务处理。请先使用无敏感信息的测试图片。最后一个插件连接断开后，本机工作台退出。卸载插件后项目原件、索引和已下载的运行文件仍保留。暂不支持外部改名跟踪和跨设备恢复。

问题反馈请附助手版本、macOS 版本和复现步骤。不要提交私人图片、访问凭据或账号信息。
