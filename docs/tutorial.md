# Compare two concert posters in PairCanvas

[English](tutorial.md) · [简体中文](tutorial.zh-CN.md) · [Install](../README.md) · [Mac preview 0.9.4-preview.4](https://github.com/Shengxiang-cn/PairCanvas-Plugins/releases/tag/v0.9.4-preview.4)

Choose a poster for a concert, give your assistant one precise edit and keep a final copy in Finder. These screenshots come from the Mac plugin. Select **EN** in the toolbar to follow along. Switching languages preserves names, prompts and artwork.

## 1. Open your local library

In a fresh chat with your connected desktop assistant, say **Open PairCanvas**. First time here? Choose a dedicated folder on your Mac. This preview remembers that folder. Only approve a connection if the assistant may read and edit **every work** in that library.

Save both sample images to Downloads. Open each link and use **Download raw file** on GitHub. Keep the filenames.

[Blue poster](../examples/orbit-blue.jpg) · [Sunset poster](../examples/orbit-sunset.jpg)

## 2. Create a work

In **Works**, click **＋ New work**. Enter `Poster` for **Work name** and `Orbit` for **Project (optional)**. Click **Create and import**. One project can hold separate works for a poster, ticket and invitation.

![New work dialog with Poster and Orbit entered](images/create.jpg)

## 3. Collect the originals

Click **Import** → **Choose images**. Select `orbit-blue.jpg` and `orbit-sunset.jpg` together, then click **Done**. In **Gallery**, check both thumbnails. Look for **2 selected** at the bottom.

![Two selected poster files and the Compare action](images/gallery.jpg)

## 4. Compare at the same scale

Click **Compare**. Look at how the date reads against each background. Click **Place side by side** to put both versions on one page. Use **Fit** if either poster is out of view.

![Compare versions with two posters](images/compare.jpg)

Wait for **Saved**. The gallery holds your originals. On the canvas you can move or resize either image independently.

![Two posters on one canvas, with two layers and a saved page](images/canvas.jpg)

## 5. Show your assistant what to change

Use **Annotation pen** to circle **18 OCT** on the blue poster. With **Select area**, drag a box around the poster and click **Copy for AI**. Paste the image into a chat that accepts images, then add a request like this one.

> Make the circled date larger. Keep the typeface, colors and layout. Send back a new version.

![A circle around the date and a selection around the blue poster](images/mark.jpg)

Copying only puts the marked image on your clipboard. For a full-resolution edit, also provide the original. Add the result to this work as a new image.

## 6. Keep the chosen version

Return to **Gallery**. Clear any selection, check just `orbit-blue.jpg` and click **Mark final**. Check Finder under your library folder.

- `Orbit/Poster/在制/` contains both original files.
- `Orbit/Poster/定稿/` contains a separate copy of the blue poster.

These folder names are stable across languages. Reopen PairCanvas and select **Orbit → Poster** to continue. The blue version should still show **Final**.
