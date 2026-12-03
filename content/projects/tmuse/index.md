---
date: "2026-12-02T00:00:00Z"
weight: 1
title: "tmuse"
subtitle: "tmux, but it clicks, and Claude picks up when things break."
author: "Mohammad Sadil Khan"
categories:
  - Software
  - Developer Tools
tags:
  - Node.js
  - Terminal
  - tmux
  - CLI
  - macOS
  - Linux
featured_image: "featured.png"
featured_image_caption: "Three panes with exit-status badges, a running-command timer and a hovered link."
role: "Solo developer"
showcase: true
links:
  - name: "View source"
    url: "https://github.com/SadilKhan/Tmuse"
  - name: "Changelog"
    url: "https://github.com/SadilKhan/Tmuse/blob/main/CHANGELOG.md"
layout: single-sidebar
share: false
---

A terminal multiplexer with tmux's keys, commands and config, where every part of the screen also works with the mouse, and Claude is one click away. It runs on macOS and Linux:

```bash
npm install -g github:SadilKhan/Tmuse
```

## Everything is clickable

Click to focus a pane, drag a divider to resize, double-click a header to zoom, drag a header onto another pane to swap them. Right-click anywhere for a menu that also shows each action's key binding, so you learn the keys as you go.

<figure class="pj-show pj-narrow">
  <img src="menu.svg" alt="tmuse right-click menu next to a pane, with key bindings" loading="lazy">
  <figcaption>Right-click on a <code>file:line</code> link: open it, or any pane action with its key.</figcaption>
</figure>

## A badge on every command

Each prompt line shows whether the command passed, its exit status and how long it took. Click a badge to copy that command's output, rerun it, or ask Claude about it.

<figure class="pj-show">
  <img src="badges.svg" alt="Prompt lines with ✓ and ✗ exit-status badges" loading="lazy">
</figure>

## Ask Claude

When a command fails, click its ✗ badge and choose **Ask Claude about this output**. The command, its exit status and its output go to Claude through your Claude Code login, and the answer appears in a popup.

<figure class="pj-show">
  <video src="ask.mp4" poster="ask-poster.jpg" autoplay muted loop playsinline preload="metadata" aria-label="Clicking a failed build's badge, asking Claude, and reading its answer"></video>
  <figcaption>A failed TypeScript build: click the badge, ask, and Claude points to the fix.</figcaption>
</figure>

## Command palette

`prefix /` fuzzy-finds every command, key binding, window, pane and recent folder.

<figure class="pj-show">
  <img src="palette.svg" alt="tmuse command palette filtered by 'lay'" loading="lazy">
</figure>

## 25 themes

Dracula, Catppuccin, Nord, Gruvbox, Tokyo Night, Rosé Pine and more, switchable live. tmux theme plugins work too.

<div class="pj-show pj-grid">
  <figure><img src="themes/catppuccin-mocha.svg" alt="Catppuccin Mocha" loading="lazy"><figcaption><b>Catppuccin Mocha</b></figcaption></figure>
  <figure><img src="themes/nord.svg" alt="Nord" loading="lazy"><figcaption><b>Nord</b></figcaption></figure>
  <figure><img src="themes/gruvbox-dark.svg" alt="Gruvbox" loading="lazy"><figcaption><b>Gruvbox</b></figcaption></figure>
  <figure><img src="themes/rose-pine-dawn.svg" alt="Rosé Pine Dawn" loading="lazy"><figcaption><b>Rosé Pine Dawn</b></figcaption></figure>
</div>

## Still tmux underneath

Prefix `C-b`, the same key bindings, the same commands and the same config syntax. `tmuse init --from-tmux` turns your `~/.tmux.conf` into a tmuse config, and sessions survive closing the terminal and even a reboot.
