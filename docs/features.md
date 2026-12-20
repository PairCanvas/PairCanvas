# PairCanvas Visual Feature Guide

**English** · [简体中文](features.zh-CN.md)　 [5-Minute Walkthrough](tutorial.md) · [Install PairCanvas](../README.md) · [Mac plugin __VERSION__](https://github.com/PairCanvas/PairCanvas/releases/tag/v__VERSION__)

A complete visual tour of the PairCanvas Mac plugin (`__VERSION__`). Every screenshot below is captured directly from the live plugin workspace.

---

## 1. Multi-Project Works Library & Connect Existing Folders

Organize every design project in one clean library with search, favorites, archive, and grid/list views. Beyond creating new works, click **Connect existing folder** in the top right to index any existing image folder inside your library root **without moving or renaming your original files**.

![Works library displaying project cards, sidebar filters, Connect existing folder, and New work buttons](images/works.jpg)

---

## 2. Batch Import, Saved Prompts & Smart Filters

Click **＋ Import** to drop or pick multiple PNG, JPEG, GIF, or WebP originals at once, or paste directly from your clipboard with `Cmd+V`. Add an optional **Batch prompt** so every draft keeps its generation note attached.

![Batch Import dialog with shared prompt input and drag-and-drop dropzone](images/intake.jpg)

Use the six built-in filters (**Pending / Shortlisted / Final / Starred / On canvas / Off canvas**) together with instant **filename or prompt search** to surface any candidate in seconds:

![Filtering six drafts down to two matching posters by typing a prompt keyword in Gallery search](images/search.jpg)

---

## 3. Side-by-Side Comparison & AI Revision Review

Select two or more thumbnails and click **Compare** to inspect color, typography, and detail at the exact same scale — ideal both for initial creative exploration and for verifying AI `v1` vs. `v2` revisions:

![Compare versions modal comparing original orbit-blue.jpg against AI-revised orbit-blue-v2.jpg](images/revision.jpg)

---

## 4. Multi-Page Infinite Canvas, Properties & Non-Destructive Crop

Split complex projects into multiple pages (for example, main poster vs. tickets & social layouts) with live thumbnails and layer ordering on the left. Select any image on the canvas to adjust coordinates, rotation, layer stacking, duplicate, or **Crop image** on the right — your full-resolution original in Gallery stays untouched.

![Multi-page canvas workbench with left pages and layers sidebar and active right-hand Properties panel](images/canvas.jpg)

---

## 5. Precision Visual Markup & `PC-...` Reference Codes

Circle or sketch directly over any draft with **Annotation pen**, frame the region with **Select area**, and click **Copy for AI**:

![Circling a date on the canvas and selecting the region for Copy for AI](images/mark.jpg)

PairCanvas copies a clean annotated preview stamped with a `PairCanvas · PC-…` footer so your assistant can resolve the exact work, page, layer, and marked area via MCP (`resolve_reference`):

![Actual clipboard image produced by Copy for AI with red markup and PairCanvas reference code footer](images/annotated-export.jpg)

---

## 6. Full-Res Original Preview, Final Picks & Finder Ownership

Marking a winner **Final** highlights it with a green badge and saves a dedicated copy under `Project/Work/Finals/` while keeping every draft untouched in `Project/Work/` (or `Drafts/` for imported folders). Replacing an existing final archives the older version under `Finals/_archive/`. Click any card to inspect full-resolution artwork, prompt metadata, **Download original**, or **Show in folder**:

![Full-resolution original preview of orbit-blue-v2.jpg showing Final status, prompt text, and Show in folder](images/preview.jpg)

---

## 7. Revision History Protection & Export

Every canvas save records a numbered revision. Open the **History** tab to inspect timestamps and click **Restore** — restoring creates a new revision so later edits are never overwritten. Use **Export** in the top bar for PNG, SVG, PDF, page JSON, or full work archives.

![Canvas History tab listing saved revisions with Restore buttons](images/history.jpg)

---

## 8. Switch languages and keep assistant libraries separate

- **Switch EN / 中文 anytime**: Toggle language from the toolbar or any modal without losing edits or renaming local folders.
- **One workspace design, separate libraries.** Codex, WorkBuddy and local MCP assistants use the same Works, Media, gallery and canvas tools. Each assistant has its own project folder and index. Use **Import copy** to bring a work package into another library deliberately. The local workspace closes after its last connection ends.
- **Need team libraries, Windows, or browser access?** Use the zero-install [PairCanvas Web App](https://paircanvas.com/app).

---

[Follow the 5-minute walkthrough →](tutorial.md) · [Back to installation guide](../README.md)
