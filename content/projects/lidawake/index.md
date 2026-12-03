---
date: "2026-12-02T00:00:00Z"
weight: 4
title: "LidAwake"
subtitle: "I want Claude working while the laptop is closed."
author: "Mohammad Sadil Khan"
tags:
  - Swift
  - SwiftUI
  - macOS
  - IOKit
featured_image: "featured.png"
featured_image_caption: "LidAwake keeping the Mac awake while Claude Code runs."
role: "Solo developer"
showcase: true
links:
  - name: "View source"
    url: "https://github.com/SadilKhan/LidAwake"
layout: single-sidebar
share: false
---

A small menu bar app that keeps a MacBook, and its network, running with the lid closed, so Claude Code, an SSH session or a long job keeps going in your bag.

## Stays awake only while it matters

Closing the lid forces sleep, and `caffeinate` can't stop that. LidAwake switches lid-close sleep off while a chosen app is running, keeps Wi-Fi up, and returns to normal sleep two minutes after the last one quits. Below 15% battery it turns itself off.

<figure class="pj-show pj-narrow">
  <img src="awake.png" alt="LidAwake staying awake with the lid closed while Claude Code runs" loading="lazy">
  <figcaption>Awake because Claude Code is running.</figcaption>
</figure>

## Choose the apps

Search your installed apps, or command-line tools such as `claude` and `codex`, and switch on the ones that should keep the Mac awake. A green dot shows which are running.

<figure class="pj-show pj-narrow">
  <img src="apps.png" alt="Searchable list of apps with toggles and Running indicators" loading="lazy">
</figure>

## Build it

```sh
git clone https://github.com/SadilKhan/LidAwake && cd LidAwake
./build.sh && open LidAwake.app
```

Needs macOS 13 or later. Quitting always restores normal sleep.
