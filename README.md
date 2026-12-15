# PairCanvas · 本机项目图库

把图片保存在自己的项目文件夹，和 AI 助手一起挑图、批注、定稿。在同一台 Apple 芯片 Mac 上，Codex 与 WorkBuddy 可分别授权连接同一个本机库。无需单独注册，插件断开后原图保留。

## 安装

请先阅读[试用许可](LICENSE.md)。个人和公司内部免费试用，禁止转售和再分发。以下两种安装方式任选一种。

### 推荐从完整包安装

选择 [Codex 完整包](https://github.com/Shengxiang-cn/PairCanvas-Plugins/releases/download/v0.9.4-preview.2/PairCanvas-codex-0.9.4-preview.2-mac-arm64.zip) 或 [WorkBuddy 完整包](https://github.com/Shengxiang-cn/PairCanvas-Plugins/releases/download/v0.9.4-preview.2/PairCanvas-workbuddy-0.9.4-preview.2-mac-arm64.zip)。对照 [SHA256SUMS](SHA256SUMS) 校验，解压到保留位置，按包内 README 将解压目录添加为本地插件市场。也可从[官网](https://paircanvas.com/#plugins)复制安装指令给助手。完整包装好后无需再次下载。

### 从 GitHub 市场安装

市场地址为 `https://github.com/Shengxiang-cn/PairCanvas-Plugins.git`。首次加载会从 [GitHub Releases](https://github.com/Shengxiang-cn/PairCanvas-Plugins/releases/tag/v0.9.4-preview.2) 下载对应的运行包，按固定 SHA-256 校验。网络较慢时可能超过助手的启动时限，建议优先用完整包。如果已添加此市场，请勿重复登记同名市场。

- WorkBuddy 用户可从「插件」左上角的加号添加市场，填入上面的网址，选择 paircanvas-studio 安装。
- 已有 Git 和 Codex CLI 的用户可先下载本仓库，检查脚本并准备运行包，再登记市场。以下命令不需要管理员权限。

```sh
git clone --depth 1 https://github.com/Shengxiang-cn/PairCanvas-Plugins.git
cd PairCanvas-Plugins
/bin/sh plugins/codex/start.sh --prepare &&
  codex plugin marketplace add "$PWD" &&
  codex plugin add paircanvas-studio@paircanvas-preview
```

普通 ChatGPT 对话尚未通过本机插件安装验证。首次下载的运行包约 72 MB，网络慢或连接超时时，可用离线包。该试用包尚未完成 Apple 公证。如遇系统拦截请保留错误信息并退出，不要关闭系统安全保护。

## 从第一张图开始

在助手里说「打开 PairCanvas，新建秋季项目的海报作品」。首次选一个专用空文件夹，核对授权对象与目录。把候选图拖入图库，确认定稿后在访达中检查「秋季/海报/在制」和「秋季/海报/定稿」。需要在画布上比较时再选择图片排版。

已有图片可用「接入已有文件夹」选择根目录内的作品文件夹，按需登记本层图片。支持 PNG、JPEG、GIF 和 WebP。关闭前等保存完成。下次从助手重新打开即可继续。

## 数据范围

本次授权覆盖整个试用库。PairCanvas 不自动把项目上传到官网或公司。助手读取的内容可能由所用模型服务处理。请先使用无敏感信息的测试图片。最后一个插件连接断开后，本机工作台退出。卸载插件后项目原件、索引和已下载的运行文件仍保留。暂不支持外部改名跟踪和跨设备恢复。

问题反馈请附助手版本、macOS 版本和复现步骤。不要提交私人图片、访问凭据或账号信息。
