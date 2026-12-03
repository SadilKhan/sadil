---
date: "2026-12-02T00:00:00Z"
weight: 3
title: "Texwise"
subtitle: "I love Overleaf, but I need fast compilation and AI integration. Don't worry, you can still share with your peers and they can edit."
author: "Mohammad Sadil Khan"
tags:
  - Swift
  - macOS
  - LaTeX
  - TypeScript
  - AI
featured_image: "featured.png"
featured_image_caption: "Editor, live PDF and Quill in one window."
role: "Solo developer"
coming_soon: true
showcase: true
links:
  - name: "GitHub"
    url: "https://github.com/SadilKhan/TexWise"
    disabled: true
layout: single-sidebar
share: false
---

A native Mac LaTeX editor with Overleaf's habits: it compiles as you type, you click between the PDF and the source, and you share a link to edit together. Quill, an AI agent, edits and reviews the document with you.

## Compiles as you type, fast

Texwise compiles what's in the editor, saved or not, from a private copy of the project. A precompiled preamble and a single engine pass when cross-references are stable make recompiles about 5× faster.

<div class="pj-show pj-stats">
  <div class="pj-stat"><b>0.31 s</b><span>to recompile a 29-page paper after an edit <s>(was 1.6 s)</s></span></div>
  <div class="pj-stat"><b>~2 s</b><span>to show an edit in a 97-page thesis <s>(was 9–10 s)</s></span></div>
  <div class="pj-stat"><b>~4 s</b><span>until the thesis's first pages appear on a cold compile <s>(was 41 s)</s></span></div>
</div>

## Quill, the LaTeX agent

Ask in plain words. Quill reads the project, makes the edit on a private copy and shows it as a diff to apply, reject or undo. It runs on the Claude Code, Codex or Antigravity CLI, or your own API key.

<figure class="pj-show">
  <video src="quill.mp4" poster="quill-poster.jpg" autoplay muted loop playsinline preload="metadata" aria-label="Asking Quill to add a table; it proposes a diff, the edit is applied and the PDF recompiles"></video>
  <figcaption>Asking Quill for a table: a diff to review, applied, and the PDF recompiled in about 2 s.</figcaption>
</figure>

- **Team mode** adds a Critic that checks the Editor's changes with a sandbox compile.
- **Auto mode** lets Quill apply its edits, compile, and fix the errors it caused.
- **Review** is a red-pen pass over the whole document, each finding with a one-click fix.

## Click between PDF and code

Double-click a word in the PDF and the editor jumps to it; ⌘-click a word in the editor and the PDF scrolls to it.

<figure class="pj-show">
  <a href="sync.png"><img src="sync.png" alt="Double-clicking Euler in the PDF selects it in the source" loading="lazy"></a>
  <figcaption>Double-clicking "Euler" in the PDF selects it in the source.</figcaption>
</figure>

## Math Lens

Put the cursor in any equation and it renders live under the line.

<figure class="pj-show pj-narrow">
  <a href="lens.png"><img src="lens.png" alt="Math Lens rendering an align environment under the cursor" loading="lazy"></a>
</figure>

## Share with your peers

<figure class="pj-show pj-narrow">
  <a href="peers.png"><img src="peers.png" alt="Two collaborators' cursors in the editor" loading="lazy"></a>
  <figcaption>Collaborators' cursors and selections, live.</figcaption>
</figure>

1. Click **Share** in the toolbar and copy a link: owner, edit or view.
2. Your peers open it in their browser, or in Texwise on their Mac, and edit with you live. Rooms are end-to-end encrypted, and the history shows who changed what.
3. No server of your own? Texwise can host from your Mac with a free temporary link: `brew install node cloudflared`, then **File ▸ Regenerate Share Link**.
