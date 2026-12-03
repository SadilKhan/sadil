---
date: "2026-12-02T00:00:00Z"
weight: 2
title: "Pagewise"
subtitle: "I need dark mode while reading PDF and AI for asking questions."
author: "Mohammad Sadil Khan"
tags:
  - Swift
  - SwiftUI
  - PDFKit
  - macOS
  - AI
featured_image: "featured.png"
featured_image_caption: "Every PDF tool in one native Mac app."
role: "Solo developer"
coming_soon: true
showcase: true
links:
  - name: "GitHub"
    url: "https://github.com/SadilKhan/Pagewise"
    disabled: true
layout: single-sidebar
share: false
---

A native Mac app for PDFs: read in a true dark mode, ask Folio about what you're reading, and use every everyday PDF tool. Everything runs on your Mac.

## Read in a true dark mode

Pages turn dark while photos and figures keep their colours. Light and Sepia are one click away, and Pagewise remembers where you left off.

<figure class="pj-show">
  <a href="read-dark.png"><img src="read-dark.png" alt="The BERT paper in Pagewise's dark reading mode" loading="lazy"></a>
  <figcaption>Dark mode, with Folio beside the page.</figcaption>
</figure>

<figure class="pj-show">
  <a href="read-sepia.png"><img src="read-sepia.png" alt="The BERT paper in Pagewise's sepia reading mode" loading="lazy"></a>
  <figcaption>Sepia, for long reads in daylight.</figcaption>
</figure>

## Ask Folio about any paper

Paste an arXiv link and Pagewise downloads the paper. Folio answers questions about it, with clickable page citations. It runs on the Claude Code or Codex CLI, or your own API key, and nothing is sent until you choose to share.

<figure class="pj-show">
  <video src="folio.mp4" poster="folio-poster.jpg" autoplay muted loop playsinline preload="metadata" aria-label="Opening the BERT paper from its arXiv link and asking Folio to explain it"></video>
  <figcaption>Opening the BERT paper from <code>arxiv.org/abs/1810.04805</code> and asking Folio to explain it.</figcaption>
</figure>

## Prompt Shield

Every PDF is checked for hidden text aimed at AI tools, such as white-on-white instructions in a résumé. Folio only reads the cleaned copy, and the report shows exactly what was hidden and where.

<figure class="pj-show">
  <a href="shield.png"><img src="shield.png" alt="Prompt Shield report for the BERT paper" loading="lazy"></a>
  <figcaption>Analyze: a report for each file, with an optional AI review.</figcaption>
</figure>

## Every PDF tool

<div class="pj-show pj-grid">
  <figure><a href="tool-edit.png"><img src="tool-edit.png" alt="Edit PDF" loading="lazy"></a><figcaption><b>Edit</b><span>Click anywhere on a page and type real, searchable text.</span></figcaption></figure>
  <figure><a href="tool-merge.png"><img src="tool-merge.png" alt="Merge PDF" loading="lazy"></a><figcaption><b>Merge</b><span>Combine files in any order, with a bookmark for each.</span></figcaption></figure>
  <figure><a href="tool-split.png"><img src="tool-split.png" alt="Split PDF" loading="lazy"></a><figcaption><b>Split</b><span>By ranges, fixed chunks, file size or bookmarks.</span></figcaption></figure>
  <figure><a href="tool-compress.png"><img src="tool-compress.png" alt="Compress PDF" loading="lazy"></a><figcaption><b>Compress</b><span>Its own optimizer: typically 20–70% smaller, checked page by page.</span></figcaption></figure>
  <figure><a href="tool-organize.png"><img src="tool-organize.png" alt="Organize PDF" loading="lazy"></a><figcaption><b>Organize</b><span>Reorder, rotate, delete, duplicate and insert pages, with undo.</span></figcaption></figure>
  <figure><a href="tool-sign.png"><img src="tool-sign.png" alt="Sign PDF" loading="lazy"></a><figcaption><b>Sign</b><span>Draw, type or upload a signature and add date or name fields.</span></figcaption></figure>
</div>
