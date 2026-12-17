# Pick a poster with PairCanvas

**English** · [简体中文](tutorial.zh-CN.md)　 | 　[Installation](../README.md) · [Full ZIPs](https://github.com/Shengxiang-cn/PairCanvas-Plugins/releases/tag/v0.9.4-preview.2)

You have two posters for the same event. Which date is easier to read on a phone? Put both designs on one canvas, ask for feedback on the date, then save the blue edition as your final pick. You'll still have both originals in Finder.

**Practice files**　[Blue poster](../examples/orbit-blue.jpg) · [Orange poster](../examples/orbit-sunset.jpg)

Open each file on GitHub and click **Download raw file**. Save both JPEGs in Downloads. Keep their original names. If you prefer your own images, use two non-sensitive PNG, JPEG, GIF or WebP files.

## 1. Open a local library

On an Apple silicon Mac, paste the following into **Codex or WorkBuddy desktop**. Skip installation if PairCanvas is already enabled.

```text
Please install PairCanvas in this assistant. https://github.com/Shengxiang-cn/PairCanvas-Plugins
```

After [installation](../README.md), start a new chat and say **Open PairCanvas**. On first use, choose a dedicated empty folder in the Mac dialog. You can't switch the library folder later in this preview. Check the assistant and folder before approving. The connection can read and write the **whole library**. The assistant's model provider may process what it reads.

Look for **已连接本机项目库** (local library connected). This preview uses Chinese controls, so the steps below give the exact labels.

## 2. Create a place for the posters

1. Click **＋ 新建作品** (New work).
2. Enter `Poster` in **作品名称** (work name) and `Orbit` in **所属项目（可选）** (project).
3. Choose **创建并收图** (Create and collect). The empty gallery opens.

![New work dialog with Poster in the first field and Orbit in the second](images/create.jpg)

A project can hold several works. If you design a ticket later, give it its own work under `Orbit`.

## 3. Compare both designs

1. Click **选择本机图片** (Choose local images) and select both JPEGs. You can also drag them into the gallery.
2. When both thumbnails appear, click **完成** (Done). Check the box on each card, or use **全选本页** (Select this page). Clicking the picture itself opens the original.
3. Look for **已选 2 张** (2 selected) in the bottom bar. Click **放到画布 ↗** (Place on canvas) once.

![Both gallery cards checked with the place-on-canvas button at bottom right](images/gallery.jpg)

Wait for **已保存** (Saved) at the top. If you can only see part of the layout, click **总览** (Fit all). Compare `18 OCT` on each poster at the same zoom level.

## 4. Point out the detail

1. Select the pencil **批注画笔** (Annotation pen) on the bottom toolbar. Circle `18 OCT` on the blue poster.
2. Choose the hatched square **框选批注区域** (Select area). Drag over the blue poster. Check the dashed outline, then click **复制给 AI** (Copy for AI).
3. Paste with **⌘V** into a chat that accepts images. Check the preview before sending. Try this request with the image.

```text
Is the circled date readable on a phone? Suggest one change to the date only. Leave the files untouched.
```

![Blue poster selected with a dashed outline, red circle around the date and Copy for AI in the toolbar](images/mark.jpg)

Copying puts the marked image on your clipboard. You decide whether to send it. The originals stay intact.

## 5. Save one final copy

1. Click **图库** (Gallery) at the top. If several cards are checked, click **清空选择** (Clear selection).
2. Check **only** `orbit-blue.jpg`. Choose **确认定稿** (Confirm final). Its card should show **定稿** (Final). The orange version stays **待选** (Pending).
3. Open your library folder in Finder. Look for these files. The preview creates the Chinese folder names shown here. **在制** holds working originals. **定稿** holds final copies.

```text
Orbit/
└── Poster/
    ├── 在制/
    │   ├── orbit-blue.jpg
    │   └── orbit-sunset.jpg
    └── 定稿/
        └── orbit-blue.jpg
```

**Check your result**　The blue JPEG in `定稿` is a clean copy of the original. The red circle belongs to the feedback image. Use **导出** (Export) separately if you need the full canvas.

## 6. Continue in a new chat

After the page is saved, start a fresh chat on the same Mac. If you switch to another supported assistant with PairCanvas installed, approve that connection separately.

```text
Open PairCanvas. In the Orbit project, find the existing Poster work. Tell me which file is final and open the existing canvas without making changes.
```

You should find `orbit-blue.jpg` marked final and both posters on the same page. If the work is missing, check the library and project name before creating anything new.

**Already have a collection?** On the library page, use **接入已有文件夹** (Connect existing folder) for a work folder inside your library. Register the images at that level. Keep file names and paths stable. This preview does not follow external renames.

[Back to PairCanvas](../README.md) · [Installation help](../README.md#troubleshooting)
