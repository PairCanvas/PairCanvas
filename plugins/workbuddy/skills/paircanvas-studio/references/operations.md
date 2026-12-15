# 对象操作说明

本画布采用 Fabric 基础对象记录，但由服务端验证字段与素材归属；不是任意 JavaScript 执行接口。

`get_context` 返回 workId、pageId、revision、targetObjects、connections、assets。指定对象时 targetObjects 只含目标；分组的子对象在 objects 中，坐标相对父组。保持既有 originX/originY、scaleX/scaleY 与分组关系，不把局部坐标当页面坐标。

## 操作

`apply_operations` 参数为 workId、pageId、baseRevision、operations 和可选 label。一批操作原子保存为一条新修订，最多500条。

| kind | 参数 | 用法 |
|---|---|---|
| add | object、可选 parentId | 新对象使用唯一稳定ID；parentId必须为已存在分组 |
| patch | id、changes | 只填修改字段；不能改 id/type/objects |
| remove | id | 移除明确对象及子对象，关联连接随之移除；历史仍保留 |
| connect | connection: id/from/to/label/color | 起止为同页两个已存在对象ID |
| disconnect | id | 移除指定连接 |

示例中只展示 operations；workId/pageId/baseRevision 必须来自实际读取：

```json
[
  {"kind":"add","object":{"id":"text_unique_id","type":"Textbox","text":"周末设计工坊","left":80,"top":60,"width":640,"fontSize":48,"fill":"#172033","fontFamily":"sans-serif"}},
  {"kind":"add","object":{"id":"shape_unique_id","type":"Rect","left":80,"top":160,"width":640,"height":8,"fill":"#ee8455"}}
]
```

实际ID由宿主生成或选择未使用值，不照抄示例。常用属性：left/top、width/height、scaleX/scaleY、angle、fill/stroke/strokeWidth、opacity。常用类型 Rect、Circle、Ellipse、Textbox、Text、IText、Image、Group、Path、Line、Triangle、Polygon、Polyline。字体必须来自用户已有可用字体；未确认时不要声称跨机器排版完全一致。

文字用 Textbox 的 text、width、fontSize、fontFamily、fontWeight、lineHeight、textAlign 等字段。修改颜色或文本时保留其他样式。背景没有独立 MCP 修改接口，可按任务创建底层背景矩形，但 add 默认放在顶层，不能假称已经调整层级。

图片必须先有当前作品中的 assetId，不能填 src、外链URL、本地路径或HTML。上传返回素材ID后，用实际像素宽高构造 Image 的 width/height，再用 scaleX/scaleY 控制显示尺寸。替换图片时考虑新宽高，避免沿用旧尺寸导致裁剪；只需替换同尺寸稿则 patch assetId 即可。图片中文字不自动成为可编辑文字图层。

## 素材与结果

`upload_asset` 接收 workId、name、base64，可选 parentId/prompt；`parentId` 表示素材衍生关系，不能指向其他作品。文件要传完整字节的base64，不加 data URL 前缀。服务端上传上限64MB，`read_asset` 上限12MB，宿主可能有更小的工具消息限制。

`record_result` 用于保存结果说明，不做图片采用，也不自动创建画布对象。仅在已有实际上传素材时填 assetId；仅在接续明确批注请求时填 parentRequestId。读取 `get_history` 可核对修订，但本版MCP不提供任意历史恢复或发布功能。
