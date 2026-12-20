# 5-Minute Walkthrough: Design a Concert Poster with Your AI Assistant

**English** · [简体中文](tutorial.zh-CN.md)　 [Visual Feature Guide](features.md) · [Install PairCanvas](../README.md) · [Mac plugin 0.9.6](https://github.com/PairCanvas/PairCanvas/releases/tag/v0.9.6)

Walk through a complete visual loop from start to finish: **create a work → batch-import 6 drafts → filter by prompt → compare side by side on canvas → circle a change for your AI → compare the v2 revision → mark final in Finder → resume in a brand-new chat.**

![Animated PairCanvas workflow: filtering 6 drafts in Gallery, comparing side by side, circling an edit on Canvas, comparing the AI v2 revision, and marking it Final](images/workflow.gif)

---

## Sample images (optional)

You can use any 2–6 images of your own. To match every screenshot below, save the two main posters (right-click → **Save Image As**), or grab the full 6-draft Orbit batch + v2 revision:

- Main pair: [Blue poster orbit-blue.jpg](https://raw.githubusercontent.com/PairCanvas/PairCanvas/v0.9.6/examples/orbit-blue.jpg) · [Sunset poster orbit-sunset.jpg](https://raw.githubusercontent.com/PairCanvas/PairCanvas/v0.9.6/examples/orbit-sunset.jpg)
- Extra alternates & v2 sample: [Mint](../examples/orbit-mint.jpg) · [Noir](../examples/orbit-noir.jpg) · [Ivory](../examples/orbit-ivory.jpg) · [Violet](../examples/orbit-violet.jpg) · [AI enlarged-date v2](../examples/orbit-blue-v2.jpg)

---

## 1. Open Works and let your assistant set up the project

Start a new chat in your connected desktop assistant (Codex, WorkBuddy, Antigravity 2, Claude Code, Cursor, and more) and send:

> Open PairCanvas. In the Orbit project, create a work called Poster and open its gallery. If it already exists, open that work instead.

**First-time setup**: macOS asks you to pick a dedicated empty folder as your local library root *(this preview remembers that folder and cannot switch roots later)*, then asks you to confirm access. Once approved, the current assistant can read and edit **every work in this plugin library** — start with non-sensitive files. Click **EN / 中文** in the top bar at any time to switch languages.

You will land in **Works**, grouped by project on the left, with **Connect existing folder** and **＋ New work** ready in the top right.

![PairCanvas Works library showing multiple project cards, project sidebar, Connect existing folder and New work buttons](images/works.jpg)

**Prefer creating it yourself?** Click **＋ New work**, enter `Poster` for **Work name** and `Orbit` for **Project (optional)**, then click **Create and import**. (Skip if your assistant already created it.)

![New work dialog with Poster as Work name and Orbit as Project](images/create.jpg)

---

## 2. Batch-import drafts and shortlist by prompt

In **Gallery**, click **＋ Import**. Enter a shared batch note in **Batch prompt** (for example `Orbit · Studio 08 · cobalt & sunset hero`), then drop images onto the box or click **Choose images**. You can also paste images straight from any chat with `Cmd+V`.

![Import dialog with batch prompt filled in and drag-and-drop area for original images](images/intake.jpg)

With 6 drafts collected, mark your favorites as **Shortlisted** and leave the rest **Pending**. Check `orbit-blue.jpg` and `orbit-sunset.jpg` to reveal the bottom bar: **2 selected | Compare | Move to pending | Shortlist | Mark final | Add to canvas**.

![Six Orbit poster drafts in Gallery with Shortlisted and Pending tags and two posters selected for Compare](images/gallery.jpg)

**Finding one draft out of dozens?** Type any filename or saved prompt keyword (such as `cobalt`) into the search box, or filter by **Pending / Shortlisted / Final / Starred / On canvas / Off canvas**.

![Searching for cobalt in Gallery instantly filters the six drafts down to the two matching hero posters](images/search.jpg)

---

## 3. Compare side by side and arrange on the canvas

With the blue and sunset posters checked, click **Compare**. Both drafts appear at the exact same scale so you can judge how clearly **18 OCT** reads against each background.

![Compare versions modal showing blue and sunset posters side by side at matching scale](images/compare.jpg)

Click **Place side by side** and wait for **Saved**. On the **Canvas**:
- The **left sidebar** organizes multiple pages (`01 Page 1`, `02 Tickets & Social`) and layers;
- The **infinite canvas** lets you zoom, pan, move, and resize freely without touching the originals in Gallery;
- Selecting any image opens full **Properties** on the right (position, rotation, layer order, **Crop image**, duplicate, copy).

![Multi-page PairCanvas canvas with two pages, layers list, selected blue poster and active Properties panel on the right](images/canvas.jpg)

---

## 4. Circle one edit and review the AI v2 revision

Suppose you love the cobalt blue poster, but **18 OCT** feels too small from across a room:

1. Select **Annotation pen** in the bottom toolbar and circle **18 OCT** on the blue poster;
2. Choose **Select area** and drag a box around the blue poster;
3. Click **Copy for AI**.

![Circling 18 OCT in red and dragging a selection box around the blue poster with Copy for AI highlighted](images/mark.jpg)

PairCanvas copies a clean annotated preview to your clipboard **with a `PairCanvas · PC-…` reference footer stamped at the bottom** (allowing your assistant to resolve the exact work, page, layer, and region):

![Actual clipboard image exported by Copy for AI, showing the red circle around 18 OCT and the PairCanvas reference code footer](images/annotated-export.jpg)

Paste that image into your AI chat and ask for the edit:

> Make the circled date much easier to read from a distance. Keep the typeface, cobalt blue background, spiral graphic and layout. Save the new version into Orbit / Poster and keep the original.

> **Tip**: Assistants with direct image output and PairCanvas tools can save the revision straight into the work with parent-version lineage. Otherwise, just drag or paste the returned image back into the same Gallery.

Once `orbit-blue-v2.jpg` arrives in Gallery, select both `orbit-blue.jpg` and `orbit-blue-v2.jpg` and click **Compare** — you can immediately verify the enlarged **18 OCT** side by side:

![Compare versions showing original orbit-blue.jpg on the left and AI-revised orbit-blue-v2.jpg with enlarged 18 OCT date on the right](images/revision.jpg)

**Several changes on one page?** Circle each detail separately and describe the change on its card. Press **Enter** to save or **Shift+Enter** for a new line. Choose **Send to AI** in the comments panel. If the assistant does not receive the list automatically, paste the numbered image into your chat or attach the downloaded file. Complete each card to clear its circle.

---

## 5. Mark the winner Final and inspect Finder

Clear the selection, check only `orbit-blue-v2.jpg`, and click **Mark final**. Gallery highlights it with a green **Final** badge while keeping all 6 earlier drafts intact:

![Gallery showing orbit-blue-v2.jpg marked with a green Final badge alongside all six preserved drafts](images/final.jpg)

Click any thumbnail to open **View original** — inspect full resolution, file size, and saved prompt, or click **Download original**, **Show in folder**, or **Edit note**:

![Full-resolution original preview of orbit-blue-v2.jpg showing Final status, saved prompt, and Show in folder button](images/preview.jpg)

Open **Finder** at the library folder you chose in Step 1. Everything is stored as plain files — even if you close your assistant or uninstall the plugin, your files stay yours:

```text
Orbit/
└── Poster/
    ├── orbit-blue.jpg
    ├── orbit-blue-v2.jpg
    ├── orbit-ivory.jpg
    ├── orbit-mint.jpg
    ├── orbit-noir.jpg
    ├── orbit-sunset.jpg
    ├── orbit-violet.jpg
    └── Finals/
        └── orbit-blue-v2.jpg
```

> New works save pure image files directly in `Project/Work/` (prompts and revision history live in the local index). `Finals/` is created only when you mark a final, and replacing an earlier final archives the superseded file into `Finals/_archive/`. Importing an existing folder keeps its originals untouched and isolates new drafts inside `Drafts/`. Marking an image final locally does not publish it to any cloud or company space.

---

## 6. Inspect revision history or resume in a new chat

Switch the right panel on Canvas to **History** to inspect every saved revision. Clicking **Restore** creates a brand-new revision from an older state so later edits are never overwritten:

![Canvas History tab listing saved revisions with timestamps and one-click Restore buttons](images/history.jpg)

Now **start a new chat** in the same assistant. If you switch assistants, you will see that assistant’s own library. To transfer a work, export its package and use **Import copy** in the destination workspace.

> Open Orbit / Poster in PairCanvas. Which file did I mark final? Show it next to the sunset poster on the existing page. If both are already there, just open the page.

Your assistant finds `orbit-blue-v2.jpg` directly by its **Final** status — no more scrolling back through old chat threads.

---

Next: [Explore the Visual Feature Guide →](features.md) · [Back to PairCanvas](../README.md) · [Connect another assistant](../README.md#local-mcp)
