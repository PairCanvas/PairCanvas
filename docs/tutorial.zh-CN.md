# 5 分钟实战：用 PairCanvas 和 AI 一起完成一张演出海报

[English](tutorial.md) · **简体中文**　 [功能全景图解](features.zh-CN.md) · [安装 PairCanvas](../README.zh-CN.md) · [Mac 插件 0.9.4-preview.4](https://github.com/Shengxiang-cn/PairCanvas-Plugins/releases/tag/v0.9.4-preview.4)

这篇教程带你用真实工作流走完 **「建作品 → 批量收 6 张图 → 提示词筛选 → 同屏比稿与画布排版 → 圈图让 AI 改出 v2 新版 → 对比定稿 → 跨聊天接续」** 完整闭环。

![PairCanvas 完整工作流演示：从 6 张候选图库、同屏比稿、画布红圈批注、AI 改稿 v1 与 v2 对比到确认定稿](images/workflow.zh-CN.gif)

---

## 准备练习素材（任选一种）

你可以直接用自己电脑里的 2–6 张备选图练习；如果想和下面每一步截图完全一致，可保存这两张主练习海报（右键 →「图片另存为」），其他备选配色图也在同目录：

- 主候选：[蓝色海报 orbit-blue.jpg](https://raw.githubusercontent.com/Shengxiang-cn/PairCanvas-Plugins/v0.9.4-preview.4/examples/orbit-blue.jpg) · [橙色海报 orbit-sunset.jpg](https://raw.githubusercontent.com/Shengxiang-cn/PairCanvas-Plugins/v0.9.4-preview.4/examples/orbit-sunset.jpg)
- 更多备选与 v2 示例：[薄荷绿](../examples/orbit-mint.jpg) · [暗夜黑](../examples/orbit-noir.jpg) · [复古白](../examples/orbit-ivory.jpg) · [霓虹紫](../examples/orbit-violet.jpg) · [AI 日期放大版 v2](../examples/orbit-blue-v2.jpg)

---

## 1. 打开作品库，让助手建好项目与作品

在已接入 PairCanvas 的桌面助手（Codex、WorkBuddy、Antigravity 2、Claude Code、Cursor 等）里新开一个聊天，直接发送：

> 打开 PairCanvas，在「Orbit」项目下新建「Poster」作品，打开它的图库。如果已经有这个作品，直接打开。

**首次打开提示**：Mac 会弹出系统窗口让你选一个专用空文件夹作为本机项目库根目录（当前试用版暂不支持后续更换根目录），随后弹出授权确认框。确认后，当前助手可读写**整个插件项目库**（建议先用非敏感练习图）。点击右上角 **中文 / EN** 可随时切换界面语言。

进入后，你会看到按项目分组的 **作品库**——既有现有项目卡片，也可以随时点右上角 **接入已有文件夹** 把电脑里现成的设计目录直接接进来。

![PairCanvas 作品库主界面，左侧按项目分组，右上角提供接入已有文件夹和新建作品入口](images/works.zh-CN.jpg)

**想手动创建？** 点右上角 **＋ 新建作品**，作品名称填 `Poster`，所属项目填 `Orbit`，点 **创建并收图**（助手已建好则直接跳过）。

![新建作品窗口中填写作品名称 Poster 与所属项目 Orbit](images/create.zh-CN.jpg)

---

## 2. 批量收齐候选图，用提示词和状态快速初筛

在作品的 **图库** 视图点击右上角 **＋ 收图**。你可以先把这一批生图共用的关键词填进 **本批提示词或说明**（例如 `Orbit · Studio 08 · cobalt & sunset hero`），再拖入图片或点 **选择图片** 批量导入。平时也可以直接把聊天里的图片 `Cmd+V` 粘贴到图库。

![收图窗口，支持填写本批提示词并拖拽或选择多张原图](images/intake.zh-CN.jpg)

导入多张候选稿后，你可以在图库里把觉得不错的几版先勾选并点 **标为入选**，其余保持 **待选**。勾选想细看的 `orbit-blue.jpg` 和 `orbit-sunset.jpg`，底部会浮出操作栏：**已选 2 张 | 比稿 | 移回待选 | 标为入选 | 确认定稿 | 放到画布**。

![6 张 Orbit 候选海报的图库网格，已标写入选与待选状态，勾选 2 张后底部显示比稿与放到画布按钮](images/gallery.zh-CN.jpg)

**几十张图里怎么秒找？** 直接在右上角搜索框输入文件名或当时记下的提示词（例如输入 `cobalt`），或者点顶部筛选栏的 **待选 / 入选 / 定稿 / 星标 / 已上画布 / 未上画布**，图库会立刻过滤出命中的候选稿。

![在图库右上角输入提示词关键词 cobalt，瞬间过滤出对应的两张主候选海报](images/search.zh-CN.jpg)

---

## 3. 同屏比稿，并排放上无限画布

勾选蓝、橙两张主候选海报，点底部 **比稿**。两张图会以相同比例并排呈现在弹窗里，方便直接比较左下角演出日期 **18 OCT** 在两种底色下的醒目程度。

![版本比较窗口，同比例并排对比蓝色与橙色两版海报](images/compare.zh-CN.jpg)

点右下角 **并排放到画布**，等右上角出现 **已保存**。进入 **画布** 后：
- **左侧栏**管理多个分页（例如 `01 Page 1` 放主海报、`02 Tickets & Social` 放延展物料）以及当前页图层；
- **中间无限画布**可以自由缩放、移动、排版，图库里的原图始终保持无损；
- **右侧属性栏**在选中任意图片后可直接调整坐标、旋转、置顶/置底、**裁剪图片** 或创建副本。

![多分页画布工作台，左侧显示分页与图层，选中蓝色海报后右侧显示完整的对象属性与裁剪操作](images/canvas.zh-CN.jpg)

---

## 4. 圈出要改的细节，发给 AI 改出 v2 新版

觉得蓝色海报的配色和螺旋图形最抓眼，但左下角的 **18 OCT** 偏小、远看不够醒目？

1. 在画布底部工具栏点 **批注画笔**，直接把蓝色海报左下角的 **18 OCT** 圈出来；
2. 点 **框选批注区域**，框住整张蓝色海报；
3. 点 **复制给 AI**。

![画布上用红笔圈出 18 OCT 日期并框选蓝色海报，底部工具栏高亮显示复制给 AI](images/mark.zh-CN.jpg)

此时剪贴板里已经生成了一张**带红圈标注且底部附带 `PairCanvas · PC-…` 编号页脚的批注图**（AI 凭这个编号可精准反查作品、分页、图层和选区）：

![点复制给 AI 后生成的真实批注图片，保留红色圈注并在左下角自动附带 PairCanvas 编号页脚](images/annotated-export.jpg)

把这张图直接粘贴到你的 AI 助手聊天框里，补上一句需求：

> 把我圈出的日期放大一点，远看也能一眼认出来。保留原字体、钴蓝底色、螺旋图形和版式，把新版收到「Orbit / Poster」里，保留原图。

> **小提示**：如果当前助手能直接生图并调用 PairCanvas 工具，新版会自动入库并关联父版本；如果助手只在聊天里出图，把新图拖回或粘贴到同一个图库即可。

新版 `orbit-blue-v2.jpg` 入库后，回到图库勾选原版 `orbit-blue.jpg` 和新版 `orbit-blue-v2.jpg`，点 **比稿**——**改稿前后的日期清晰度差异一目了然**：

![版本比较窗口中并排对比原版 orbit-blue.jpg 与 AI 改稿后的 orbit-blue-v2.jpg，新版 18 OCT 日期明显放大](images/revision.zh-CN.jpg)

---

## 5. 确认定稿，查看原图信息与访达真实文件夹

确认 `orbit-blue-v2.jpg` 达到预期后，清空当前勾选，只选中 `orbit-blue-v2.jpg`，点击 **确认定稿**。图库里会立刻亮起绿色的 **定稿** 徽章，所有 6 张过程稿原图依然完好保留，随时可复用：

![图库中 orbit-blue-v2.jpg 已标上绿色定稿徽章，其余 6 张过程稿和入选稿继续保留](images/final.zh-CN.jpg)

点击任意缩略图即可打开 **原图详情预览**，查看完整清晰度、文件大小、保存的提示词，并一键 **下载原图**、**在文件夹中显示** 或 **编辑说明**：

![原图详情预览窗口，展示 orbit-blue-v2.jpg 完整画面、定稿状态、保存的提示词与在文件夹中显示按钮](images/preview.zh-CN.jpg)

打开 Mac **访达（Finder）** 进入第 1 步选择的项目库根目录，你会看到整整齐齐的真实文件夹——**关掉助手或卸载插件，原图和定稿都归你所有**：

```text
Orbit/
└── Poster/
    ├── 在制/
    │   ├── orbit-blue.jpg
    │   ├── orbit-blue-v2.jpg
    │   ├── orbit-ivory.jpg
    │   ├── orbit-mint.jpg
    │   ├── orbit-noir.jpg
    │   ├── orbit-sunset.jpg
    │   └── orbit-violet.jpg
    └── 定稿/
        └── orbit-blue-v2.jpg
```

> 切换中英文界面不会改动 `在制/` 与 `定稿/` 两个目录名。本机定稿保存在你的 Mac 上，不会自动上传或发布到公司空间。

---

## 6. 随时回看历史修订，或换个聊天接着做

在画布右上角切到 **历史** 面板，可以看到当前分页每一次保存的修订记录，点 **恢复** 会基于旧版创建一条新修订，不会覆盖或丢失后来的改稿：

![画布右侧的历史修订面板，列出每次保存的时间戳与一键恢复按钮](images/history.zh-CN.jpg)

现在可以关掉刚才的聊天，**新开一个聊天**（甚至换用同一台 Mac 上接入的另一款助手，按提示确认连接），发送：

> 打开 PairCanvas 的「Orbit / Poster」。上次我选的定稿是哪个文件？把它和橙色海报放在原来的分页上对比。如果两张图已经在那一页，直接打开就好。

助手会直接根据项目里的 **定稿** 标记找出 `orbit-blue-v2.jpg`，完全不用再翻漫长的旧聊天记录。

---

下一步：[查看全功能图解手册 →](features.zh-CN.md) · [回到 PairCanvas 首页](../README.zh-CN.md) · [接入其他桌面助手](../README.zh-CN.md#本机-mcp)
