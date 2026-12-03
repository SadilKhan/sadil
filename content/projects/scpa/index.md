---
date: "2022-08-12T00:00:00Z"
weight: 5
title: "Swedish Crossword Puzzle, Built from Scratch in Java"
subtitle: "A complete redesign of the Swedish-style crossword as a Java Swing desktop game — 19 classes, 2 interfaces, 2 enums, structured as a study in clean OOP."
summary: "A complete Swedish-style crossword game in Java Swing — 19 classes across three packages, with abstract square hierarchies, an on-screen random-key keyboard for hint squares, and a single-keyboard listener that swaps cleanly as the user clicks around the board."
author: "Mohammad Sadil Khan"
categories:
  - Java
  - Object-Oriented Design
  - Software
  - Game
tags:
  - Java
  - Swing
  - OOP
  - Inheritance
  - Polymorphism
featured_image: "featured.png"
featured_image_caption: "The redesigned Swedish-style crossword running on Java Swing."
role: "Solo developer"
links:
  - name: "View source"
    url: "https://github.com/SadilKhan/MLDM-2020-2022/tree/main/Semester%203%20-%20KUL/Introduction%20to%20Object%20Oriented%20Programming/Java%20Project"
  - name: "Read the original report (PDF)"
    url: "report_java_scpa.pdf"
layout: single-sidebar
share: false
commentable: true
show_related: true
---

<style>
/* ---- Figure framing shared across all SVG figures on this page ---- */
.sc-fig {
  margin: 2.4rem auto;
  max-width: 720px;
}
.sc-fig svg {
  width: 100%;
  height: auto;
  display: block;
  border-radius: 12px;
  background: #f1f4ec;
  box-shadow: 0 1px 2px rgba(15,15,15,0.04), 0 12px 32px rgba(15,15,15,0.07);
}
.sc-fig figcaption {
  margin-top: 0.75rem;
  font-size: 0.86rem;
  color: #8a857d;
  text-align: center;
  font-style: italic;
  line-height: 1.5;
}
.sc-fig figcaption strong { color: #3d4fb0; font-style: normal; font-weight: 600; letter-spacing: 0.04em; text-transform: uppercase; font-size: 0.74rem; }
</style>

A **Swedish-style crossword** is the variant you see in Scandinavian newspapers: clues live *inside* the grid as little inset boxes — no separate numbered clue list. Highlighted squares spell out a hidden phrase at the bottom. It is compact, self-contained, and surprisingly fiddly to build well.

This project rebuilds one from scratch in Java Swing as a single-player desktop game. The point is not the crossword itself — it is the **architecture**: how a deliberately small problem can be a vehicle for every core OOP idea, applied in earnest rather than as a textbook exercise.

## The game, in motion

{{< raw >}}
<figure class="sc-fig">
<svg viewBox="0 0 720 400" xmlns="http://www.w3.org/2000/svg" role="img" aria-label="Animated mockup of the Swedish crossword game window with clues panel on the left, the crossword grid in the centre, the solution row at the bottom, and an on-screen keyboard.">
  <defs>
    <linearGradient id="sc-bezel" x1="0" y1="0" x2="0" y2="1">
      <stop offset="0" stop-color="#ffffff"/>
      <stop offset="1" stop-color="#e2e9d9"/>
    </linearGradient>
    <filter id="sc-soft" x="-10%" y="-10%" width="120%" height="120%">
      <feGaussianBlur stdDeviation="1.2"/>
    </filter>
  </defs>
  <style>
    .sc-bg { fill: url(#sc-bezel); }
    .sc-chrome { fill: #e8eee0; stroke: rgba(15,15,15,0.10); stroke-width: 1; }
    .sc-bar  { fill: #dde3d4; }
    .sc-text { font-family: 'DM Sans', sans-serif; }
    .sc-h    { font-size: 9px; font-weight: 700; letter-spacing: 0.2em; fill: #8a857d; text-transform: uppercase; }
    .sc-body { font-size: 10.5px; fill: #555; }
    .sc-letter { font-family: 'DM Serif Display', Georgia, serif; font-size: 17px; fill: #191c24; text-anchor: middle; }

    .sc-cell-w { fill: #ffffff; stroke: rgba(15,15,15,0.18); stroke-width: 1; }
    .sc-cell-k { fill: #1a1715; stroke: rgba(15,15,15,0.18); }
    .sc-cell-b { fill: #cfe4f2; stroke: rgba(15,15,15,0.18); }
    .sc-cell-g { fill: #cfd2cb; stroke: rgba(15,15,15,0.18); }

    .sc-clue { fill: #e8eee0; }
    .sc-clue-t { font-family: 'DM Sans', sans-serif; font-size: 6.6px; fill: #5a4f43; }
    .sc-arrow { stroke: #3d4fb0; stroke-width: 1.3; fill: none; stroke-linecap: round; }

    .sc-highlight { fill: rgba(201,119,58,0.18); stroke: #3d4fb0; stroke-width: 1.5; }
    .sc-cursor { fill: #191c24; }

    .sc-kbd { fill: #fffdf8; stroke: rgba(15,15,15,0.10); stroke-width: 1; }
    .sc-key { fill: #ffffff; stroke: rgba(15,15,15,0.12); }
    .sc-key-text { font-family: 'DM Sans', sans-serif; font-size: 8px; font-weight: 600; fill: #2a2620; text-anchor: middle; }

    /* Cycle 1: type into cell A (col 2 row 1).  Cycle 2: type into cell B (col 4 row 2). */
    @keyframes sc-letter-a {
      0%, 5% { opacity: 0; }
      6%, 38% { opacity: 1; }
      39%, 100% { opacity: 1; }
    }
    @keyframes sc-letter-b {
      0%, 45% { opacity: 0; }
      48%, 100% { opacity: 1; }
    }
    @keyframes sc-highlight-a {
      0%, 4% { opacity: 0; }
      5%, 42% { opacity: 1; }
      45%, 100% { opacity: 0; }
    }
    @keyframes sc-highlight-b {
      0%, 45% { opacity: 0; }
      48%, 92% { opacity: 1; }
      95%, 100% { opacity: 0; }
    }
    @keyframes sc-cursor-fly {
      0%   { transform: translate(258px, 196px); }
      18%  { transform: translate(258px, 196px); }
      40%  { transform: translate(285px, 215px); }
      50%  { transform: translate(322px, 226px); }
      72%  { transform: translate(322px, 226px); }
      92%  { transform: translate(258px, 196px); }
      100% { transform: translate(258px, 196px); }
    }
    @keyframes sc-kbd-glow {
      0%, 35% { opacity: 0.55; }
      40%, 90% { opacity: 1; }
      95%, 100% { opacity: 0.55; }
    }

    .sc-letter-a { animation: sc-letter-a 7s linear infinite both; }
    .sc-letter-b { animation: sc-letter-b 7s linear infinite both; opacity: 0; }
    .sc-hi-a     { animation: sc-highlight-a 7s linear infinite both; }
    .sc-hi-b     { animation: sc-highlight-b 7s linear infinite both; opacity: 0; }
    .sc-cursor-g { animation: sc-cursor-fly 7s var(--ease, cubic-bezier(0.22,1,0.36,1)) infinite both; }
    .sc-kbd-g    { animation: sc-kbd-glow 7s ease-in-out infinite both; }

    @media (prefers-reduced-motion: reduce) {
      .sc-letter-a, .sc-letter-b, .sc-hi-a, .sc-hi-b, .sc-cursor-g, .sc-kbd-g { animation: none; }
      .sc-letter-a, .sc-hi-a, .sc-cursor-g, .sc-kbd-g { opacity: 1; }
      .sc-letter-b, .sc-hi-b { opacity: 0; }
    }
  </style>

  <!-- Frame -->
  <rect class="sc-bg" x="0" y="0" width="720" height="400"/>
  <rect class="sc-chrome" x="14" y="14" width="692" height="372" rx="10"/>
  <rect class="sc-bar" x="14" y="14" width="692" height="22" rx="10"/>
  <circle cx="30" cy="25" r="3.6" fill="#3d4fb0"/>
  <circle cx="42" cy="25" r="3.6" fill="#e6d6a0"/>
  <circle cx="54" cy="25" r="3.6" fill="#8c9b6a"/>
  <text class="sc-text sc-h" x="360" y="29" text-anchor="middle">Swedish Crossword · Java Swing</text>

  <!-- Clues panel (left) -->
  <rect class="sc-clue" x="28" y="50" width="148" height="280" rx="6"/>
  <text class="sc-text sc-h" x="40" y="68">Clues</text>
  <text class="sc-clue-t" x="40" y="86">→ Capital city of</text>
  <text class="sc-clue-t" x="40" y="96">   Sweden (9)</text>
  <text class="sc-clue-t" x="40" y="116">↓ Nordic mythology</text>
  <text class="sc-clue-t" x="40" y="126">   thunder god (4)</text>
  <text class="sc-clue-t" x="40" y="146">→ Frozen water (3)</text>
  <text class="sc-clue-t" x="40" y="166">↓ Type of fish</text>
  <text class="sc-clue-t" x="40" y="176">   in lakes (5)</text>
  <text class="sc-clue-t" x="40" y="196">→ Opposite of cold (3)</text>
  <text class="sc-clue-t" x="40" y="216">↓ Wood-burning</text>
  <text class="sc-clue-t" x="40" y="226">   stove (5)</text>
  <text class="sc-clue-t" x="40" y="246">→ Used to ski (4)</text>
  <text class="sc-clue-t" x="40" y="266">↓ Wide road (6)</text>
  <text class="sc-clue-t" x="40" y="286">→ Letter combo</text>
  <text class="sc-clue-t" x="40" y="296">   typed below (5)</text>

  <!-- Board (centre) — 7 cols x 5 rows, 30px cells, origin (192, 58) -->
  <g transform="translate(192, 58)">
    <!-- Row 1 -->
    <rect class="sc-cell-w" x="0"   y="0"   width="30" height="30"/>
    <rect class="sc-cell-w" x="30"  y="0"   width="30" height="30"/>
    <rect class="sc-cell-w" x="60"  y="0"   width="30" height="30"/>
    <rect class="sc-cell-k" x="90"  y="0"   width="30" height="30"/>
    <rect class="sc-cell-w" x="120" y="0"   width="30" height="30"/>
    <rect class="sc-cell-w" x="150" y="0"   width="30" height="30"/>
    <rect class="sc-cell-b" x="180" y="0"   width="30" height="30"/>
    <!-- Row 2 -->
    <rect class="sc-cell-b" x="0"   y="30"  width="30" height="30"/>
    <rect class="sc-cell-w" x="30"  y="30"  width="30" height="30"/>
    <rect class="sc-cell-w" x="60"  y="30"  width="30" height="30"/>
    <rect class="sc-cell-w" x="90"  y="30"  width="30" height="30"/>
    <rect class="sc-cell-w" x="120" y="30"  width="30" height="30"/>
    <rect class="sc-cell-k" x="150" y="30"  width="30" height="30"/>
    <rect class="sc-cell-w" x="180" y="30"  width="30" height="30"/>
    <!-- Row 3 -->
    <rect class="sc-cell-w" x="0"   y="60"  width="30" height="30"/>
    <rect class="sc-cell-k" x="30"  y="60"  width="30" height="30"/>
    <rect class="sc-cell-w" x="60"  y="60"  width="30" height="30"/>
    <rect class="sc-cell-w" x="90"  y="60"  width="30" height="30"/>
    <rect class="sc-cell-w" x="120" y="60"  width="30" height="30"/>
    <rect class="sc-cell-w" x="150" y="60"  width="30" height="30"/>
    <rect class="sc-cell-w" x="180" y="60"  width="30" height="30"/>
    <!-- Row 4 -->
    <rect class="sc-cell-w" x="0"   y="90"  width="30" height="30"/>
    <rect class="sc-cell-w" x="30"  y="90"  width="30" height="30"/>
    <rect class="sc-cell-b" x="60"  y="90"  width="30" height="30"/>
    <rect class="sc-cell-w" x="90"  y="90"  width="30" height="30"/>
    <rect class="sc-cell-w" x="120" y="90"  width="30" height="30"/>
    <rect class="sc-cell-w" x="150" y="90"  width="30" height="30"/>
    <rect class="sc-cell-k" x="180" y="90"  width="30" height="30"/>
    <!-- Row 5 -->
    <rect class="sc-cell-k" x="0"   y="120" width="30" height="30"/>
    <rect class="sc-cell-w" x="30"  y="120" width="30" height="30"/>
    <rect class="sc-cell-w" x="60"  y="120" width="30" height="30"/>
    <rect class="sc-cell-w" x="90"  y="120" width="30" height="30"/>
    <rect class="sc-cell-w" x="120" y="120" width="30" height="30"/>
    <rect class="sc-cell-w" x="150" y="120" width="30" height="30"/>
    <rect class="sc-cell-w" x="180" y="120" width="30" height="30"/>

    <!-- A clue arrow inside one black cell (Swedish style: clue inside grid) -->
    <path class="sc-arrow" d="M93 6 L102 6 L102 26"/>
    <path class="sc-arrow" d="M97 22 L102 27 L108 22"/>
    <text class="sc-clue-t" x="92" y="14" fill="#e7c79a">→</text>

    <!-- Highlight + typed letter on cell A (row1 col2) -->
    <rect class="sc-hi-a sc-highlight" x="30" y="0" width="30" height="30"/>
    <text class="sc-letter sc-letter-a" x="45" y="22">I</text>
    <!-- Highlight + typed letter on cell B (row2 col4) -->
    <rect class="sc-hi-b sc-highlight" x="120" y="30" width="30" height="30"/>
    <text class="sc-letter sc-letter-b" x="135" y="52">C</text>
  </g>

  <!-- Solution row (bottom) -->
  <g transform="translate(192, 232)">
    <text class="sc-text sc-h" x="0" y="-6">Solution phrase</text>
    <rect class="sc-cell-g" x="0"   y="0" width="30" height="30"/>
    <rect class="sc-cell-g" x="32"  y="0" width="30" height="30"/>
    <rect class="sc-cell-g" x="64"  y="0" width="30" height="30"/>
    <rect class="sc-cell-g" x="96"  y="0" width="30" height="30"/>
    <rect class="sc-cell-g" x="128" y="0" width="30" height="30"/>
    <rect class="sc-cell-g" x="160" y="0" width="30" height="30"/>
    <rect class="sc-cell-g" x="192" y="0" width="30" height="30"/>
    <g>
      <rect x="232" y="0" width="58" height="30" rx="6" fill="#3d4fb0"/>
      <text class="sc-text" font-size="11" font-weight="700" fill="#fff" x="261" y="20" text-anchor="middle">Check</text>
    </g>
  </g>

  <!-- Floating on-screen keyboard (right) -->
  <g class="sc-kbd-g" transform="translate(440, 92)">
    <rect class="sc-kbd" x="0" y="0" width="246" height="200" rx="10"/>
    <text class="sc-text sc-h" x="14" y="20">On-screen keyboard</text>
    <!-- Rows -->
    <g transform="translate(14, 30)">
      <!-- row 1 -->
      <g>
        <rect class="sc-key" x="0"   y="0"  width="22" height="22" rx="4"/><text class="sc-key-text" x="11" y="15">A</text>
        <rect class="sc-key" x="24"  y="0"  width="22" height="22" rx="4"/><text class="sc-key-text" x="35" y="15">Z</text>
        <rect class="sc-key" x="48"  y="0"  width="22" height="22" rx="4"/><text class="sc-key-text" x="59" y="15">E</text>
        <rect class="sc-key" x="72"  y="0"  width="22" height="22" rx="4"/><text class="sc-key-text" x="83" y="15">R</text>
        <rect class="sc-key" x="96"  y="0"  width="22" height="22" rx="4"/><text class="sc-key-text" x="107" y="15">T</text>
        <rect class="sc-key" x="120" y="0"  width="22" height="22" rx="4"/><text class="sc-key-text" x="131" y="15">Y</text>
        <rect class="sc-key" x="144" y="0"  width="22" height="22" rx="4"/><text class="sc-key-text" x="155" y="15">U</text>
        <rect class="sc-key" x="168" y="0"  width="22" height="22" rx="4"/><text class="sc-key-text" x="179" y="15">I</text>
        <rect class="sc-key" x="192" y="0"  width="22" height="22" rx="4"/><text class="sc-key-text" x="203" y="15">O</text>
        <rect class="sc-key" x="216" y="0"  width="22" height="22" rx="4"/><text class="sc-key-text" x="227" y="15">P</text>
      </g>
      <g transform="translate(8, 28)">
        <rect class="sc-key" x="0"   y="0" width="22" height="22" rx="4"/><text class="sc-key-text" x="11" y="15">Q</text>
        <rect class="sc-key" x="24"  y="0" width="22" height="22" rx="4"/><text class="sc-key-text" x="35" y="15">S</text>
        <rect class="sc-key" x="48"  y="0" width="22" height="22" rx="4"/><text class="sc-key-text" x="59" y="15">D</text>
        <rect class="sc-key" x="72"  y="0" width="22" height="22" rx="4"/><text class="sc-key-text" x="83" y="15">F</text>
        <rect class="sc-key" x="96"  y="0" width="22" height="22" rx="4"/><text class="sc-key-text" x="107" y="15">G</text>
        <rect class="sc-key" x="120" y="0" width="22" height="22" rx="4"/><text class="sc-key-text" x="131" y="15">H</text>
        <rect class="sc-key" x="144" y="0" width="22" height="22" rx="4"/><text class="sc-key-text" x="155" y="15">J</text>
        <rect class="sc-key" x="168" y="0" width="22" height="22" rx="4"/><text class="sc-key-text" x="179" y="15">K</text>
        <rect class="sc-key" x="192" y="0" width="22" height="22" rx="4"/><text class="sc-key-text" x="203" y="15">L</text>
        <rect class="sc-key" x="216" y="0" width="22" height="22" rx="4"/><text class="sc-key-text" x="227" y="15">M</text>
      </g>
      <g transform="translate(24, 56)">
        <rect class="sc-key" x="0"   y="0" width="22" height="22" rx="4"/><text class="sc-key-text" x="11" y="15">W</text>
        <rect class="sc-key" x="24"  y="0" width="22" height="22" rx="4"/><text class="sc-key-text" x="35" y="15">X</text>
        <rect class="sc-key" x="48"  y="0" width="22" height="22" rx="4"/><text class="sc-key-text" x="59" y="15">C</text>
        <rect class="sc-key" x="72"  y="0" width="22" height="22" rx="4"/><text class="sc-key-text" x="83" y="15">V</text>
        <rect class="sc-key" x="96"  y="0" width="22" height="22" rx="4"/><text class="sc-key-text" x="107" y="15">B</text>
        <rect class="sc-key" x="120" y="0" width="22" height="22" rx="4"/><text class="sc-key-text" x="131" y="15">N</text>
        <rect class="sc-key" x="144" y="0" width="22" height="22" rx="4" fill="#3d4fb0" stroke="#a25e2c"/>
        <text class="sc-key-text" x="155" y="15" fill="#fff">⌫</text>
      </g>
      <text class="sc-clue-t" x="0" y="118" fill="#8a857d">Pops up on click · disposed on next click</text>
    </g>
  </g>

  <!-- Animated cursor (group) -->
  <g class="sc-cursor-g">
    <path class="sc-cursor" d="M0 0 L0 16 L4 12 L7 18 L9 17 L6 11 L11 11 Z" filter="url(#sc-soft)"/>
    <path d="M0 0 L0 16 L4 12 L7 18 L9 17 L6 11 L11 11 Z" fill="#fff" opacity="0.85" transform="scale(0.78) translate(1,1)"/>
  </g>

  <!-- Legend swatches -->
  <g transform="translate(192, 308)">
    <rect class="sc-cell-w" x="0" y="0" width="14" height="14"/><text class="sc-text" font-size="10" fill="#5a4f43" x="20" y="11">letter</text>
    <rect class="sc-cell-k" x="62" y="0" width="14" height="14"/><text class="sc-text" font-size="10" fill="#5a4f43" x="82" y="11">block</text>
    <rect class="sc-cell-b" x="120" y="0" width="14" height="14"/><text class="sc-text" font-size="10" fill="#5a4f43" x="140" y="11">hint (random keys)</text>
    <rect class="sc-cell-g" x="246" y="0" width="14" height="14"/><text class="sc-text" font-size="10" fill="#5a4f43" x="266" y="11">solution</text>
  </g>
</svg>
<figcaption><strong>Figure 1</strong> · The game window. Clues sit inside the grid (Swedish-style), every click on a letter cell pops up an on-screen keyboard, and the gray row at the bottom collects letters that spell out the puzzle's hidden phrase.</figcaption>
</figure>
{{< /raw >}}

The whole game is a single `JFrame` composed of three panels — clues on the left, the playing grid in the centre, and a solution row at the bottom with a **Check** button — plus a floating on-screen keyboard that only appears when you click a square.

## Anatomy of the board: four kinds of square

Most of the design pressure lives in the squares themselves. The grid is uniform on the outside but heterogeneous on the inside: each cell is a small state machine with its own colour, its own legal letters, and its own keyboard.

{{< raw >}}
<figure class="sc-fig">
<svg viewBox="0 0 720 260" xmlns="http://www.w3.org/2000/svg" role="img" aria-label="Four square types side by side: Regular accepts any letter, Black is a blocker, Blue offers a random-key hint keyboard, Gray collects the solution phrase.">
  <style>
    .sq-text { font-family: 'DM Sans', sans-serif; }
    .sq-h    { font-size: 10.5px; font-weight: 700; letter-spacing: 0.16em; fill: #191c24; text-transform: uppercase; }
    .sq-sub  { font-size: 9.5px; fill: #8a857d; }
    .sq-body { font-size: 10.5px; fill: #4a443c; }
    .sq-letter { font-family: 'DM Serif Display', Georgia, serif; font-size: 26px; fill: #191c24; text-anchor: middle; }
    .sq-mini-key { stroke: rgba(15,15,15,0.15); fill: #fff; }
    .sq-mini-key-on { stroke: #3d4fb0; fill: #ffe4cf; }
    .sq-mini-key-disabled { stroke: rgba(15,15,15,0.10); fill: #e8eee0; }
    .sq-card { fill: #fff; stroke: rgba(15,15,15,0.10); }

    @keyframes sq-cycle {
      0%, 20% { transform: translateY(0px); opacity: 1; }
      24%, 100% { opacity: 0.45; transform: translateY(0px); }
    }
    @keyframes sq-cycle-2 { 0%, 22% { opacity: 0.45; } 26%, 46% { opacity: 1; } 48%, 100% { opacity: 0.45; } }
    @keyframes sq-cycle-3 { 0%, 48% { opacity: 0.45; } 52%, 70% { opacity: 1; } 73%, 100% { opacity: 0.45; } }
    @keyframes sq-cycle-4 { 0%, 72% { opacity: 0.45; } 76%, 96% { opacity: 1; } 99%, 100% { opacity: 0.45; } }

    .sq-card-1 { animation: sq-cycle    9s ease-in-out infinite both; }
    .sq-card-2 { animation: sq-cycle-2 9s ease-in-out infinite both; }
    .sq-card-3 { animation: sq-cycle-3 9s ease-in-out infinite both; }
    .sq-card-4 { animation: sq-cycle-4 9s ease-in-out infinite both; }

    @keyframes sq-random-shuffle {
      0%, 25% { transform: translateX(0); }
      33%, 58% { transform: translateX(24px); }
      66%, 91% { transform: translateX(-24px); }
    }
    .sq-shuffle { animation: sq-random-shuffle 9s ease-in-out infinite both; }

    @media (prefers-reduced-motion: reduce) {
      .sq-card-1, .sq-card-2, .sq-card-3, .sq-card-4 { animation: none; opacity: 1; }
      .sq-shuffle { animation: none; }
    }
  </style>

  <rect fill="#f1f4ec" x="0" y="0" width="720" height="260"/>

  <!-- Card 1: Regular -->
  <g class="sq-card-1" transform="translate(20, 30)">
    <rect class="sq-card" x="0" y="0" width="160" height="200" rx="10"/>
    <text class="sq-text sq-h" x="80" y="22" text-anchor="middle">Regular</text>
    <text class="sq-text sq-sub" x="80" y="36" text-anchor="middle">PlainTextbox</text>
    <rect x="55" y="50" width="50" height="50" fill="#fff" stroke="rgba(15,15,15,0.25)"/>
    <text class="sq-letter" x="80" y="84">A</text>
    <text class="sq-text sq-body" x="80" y="124" text-anchor="middle">Any letter accepted.</text>
    <text class="sq-text sq-body" x="80" y="138" text-anchor="middle">Full AZERTY keyboard.</text>
    <!-- Mini full keyboard -->
    <g transform="translate(20, 156)">
      <rect class="sq-mini-key" x="0"   y="0" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key" x="13"  y="0" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key" x="26"  y="0" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key" x="39"  y="0" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key" x="52"  y="0" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key" x="65"  y="0" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key" x="78"  y="0" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key" x="91"  y="0" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key" x="104" y="0" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key" x="117" y="0" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key" x="6"   y="14" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key" x="19"  y="14" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key" x="32"  y="14" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key" x="45"  y="14" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key" x="58"  y="14" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key" x="71"  y="14" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key" x="84"  y="14" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key" x="97"  y="14" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key" x="110" y="14" width="11" height="11" rx="2"/>
    </g>
  </g>

  <!-- Card 2: Black -->
  <g class="sq-card-2" transform="translate(200, 30)">
    <rect class="sq-card" x="0" y="0" width="160" height="200" rx="10"/>
    <text class="sq-text sq-h" x="80" y="22" text-anchor="middle">Black</text>
    <text class="sq-text sq-sub" x="80" y="36" text-anchor="middle">BlackTextbox</text>
    <rect x="55" y="50" width="50" height="50" fill="#1a1715" stroke="rgba(15,15,15,0.30)"/>
    <line x1="60" y1="55" x2="100" y2="95" stroke="#3a3733" stroke-width="2"/>
    <line x1="100" y1="55" x2="60" y2="95" stroke="#3a3733" stroke-width="2"/>
    <text class="sq-text sq-body" x="80" y="124" text-anchor="middle">Permanent blocker.</text>
    <text class="sq-text sq-body" x="80" y="138" text-anchor="middle">Non-interactive —</text>
    <text class="sq-text sq-body" x="80" y="152" text-anchor="middle">may carry a clue arrow.</text>
    <path d="M62 178 L78 178" stroke="#3d4fb0" stroke-width="1.5" fill="none"/>
    <path d="M74 174 L80 178 L74 182" stroke="#3d4fb0" stroke-width="1.5" fill="none"/>
    <text class="sq-text sq-sub" x="88" y="182">clue</text>
  </g>

  <!-- Card 3: Blue (hint) -->
  <g class="sq-card-3" transform="translate(380, 30)">
    <rect class="sq-card" x="0" y="0" width="160" height="200" rx="10"/>
    <text class="sq-text sq-h" x="80" y="22" text-anchor="middle">Blue (hint)</text>
    <text class="sq-text sq-sub" x="80" y="36" text-anchor="middle">BlueTextbox</text>
    <rect x="55" y="50" width="50" height="50" fill="#cfe4f2" stroke="rgba(15,15,15,0.30)"/>
    <text class="sq-letter" x="80" y="84" fill="#2a4a66">?</text>
    <text class="sq-text sq-body" x="80" y="124" text-anchor="middle">Only 4 random keys</text>
    <text class="sq-text sq-body" x="80" y="138" text-anchor="middle">+ the true answer enabled.</text>
    <!-- Mini limited keyboard -->
    <g class="sq-shuffle" transform="translate(20, 156)">
      <rect class="sq-mini-key-disabled" x="0"   y="0" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key-on"       x="13"  y="0" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key-disabled" x="26"  y="0" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key-on"       x="39"  y="0" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key-disabled" x="52"  y="0" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key-disabled" x="65"  y="0" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key-on"       x="78"  y="0" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key-disabled" x="91"  y="0" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key-on"       x="104" y="0" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key-disabled" x="117" y="0" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key-disabled" x="6"   y="14" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key-on"       x="19"  y="14" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key-disabled" x="32"  y="14" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key-disabled" x="45"  y="14" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key-disabled" x="58"  y="14" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key-disabled" x="71"  y="14" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key-disabled" x="84"  y="14" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key-disabled" x="97"  y="14" width="11" height="11" rx="2"/>
      <rect class="sq-mini-key-disabled" x="110" y="14" width="11" height="11" rx="2"/>
    </g>
  </g>

  <!-- Card 4: Gray (solution) -->
  <g class="sq-card-4" transform="translate(560, 30)">
    <rect class="sq-card" x="0" y="0" width="140" height="200" rx="10"/>
    <text class="sq-text sq-h" x="70" y="22" text-anchor="middle">Gray</text>
    <text class="sq-text sq-sub" x="70" y="36" text-anchor="middle">GrayTextbox</text>
    <rect x="45" y="50" width="50" height="50" fill="#cfd2cb" stroke="rgba(15,15,15,0.25)"/>
    <text class="sq-letter" x="70" y="84">S</text>
    <text class="sq-text sq-body" x="70" y="124" text-anchor="middle">Lives in the bottom row.</text>
    <text class="sq-text sq-body" x="70" y="138" text-anchor="middle">Reveals the hidden</text>
    <text class="sq-text sq-body" x="70" y="152" text-anchor="middle">solution phrase.</text>
    <g transform="translate(14, 168)">
      <rect x="0"  y="0" width="10" height="14" fill="#cfd2cb" stroke="rgba(15,15,15,0.20)"/>
      <rect x="11" y="0" width="10" height="14" fill="#cfd2cb" stroke="rgba(15,15,15,0.20)"/>
      <rect x="22" y="0" width="10" height="14" fill="#cfd2cb" stroke="rgba(15,15,15,0.20)"/>
      <rect x="33" y="0" width="10" height="14" fill="#cfd2cb" stroke="rgba(15,15,15,0.20)"/>
      <rect x="44" y="0" width="10" height="14" fill="#cfd2cb" stroke="rgba(15,15,15,0.20)"/>
      <rect x="58" y="0" width="36" height="14" fill="#3d4fb0" rx="3"/>
      <text class="sq-text" font-size="8" font-weight="700" fill="#fff" x="76" y="11" text-anchor="middle">Check</text>
    </g>
  </g>
</svg>
<figcaption><strong>Figure 2</strong> · Four square types, four behaviours. They share a single abstract parent and differ only in colour, keyboard, and legality — a textbook case for inheritance and polymorphism.</figcaption>
</figure>
{{< /raw >}}

The **blue squares** carry the most interesting trick. Each one offers a tiny keyboard with only **four random letters and the correct letter** enabled — a soft hint. To stop the hint from re-rolling every click, each blue cell stores its enabled-key set as metadata on a `TextBoxInfo` object the first time it appears, and reuses that set thereafter.

## From a text file to a playable game

Boards are not hard-coded. The game reads a small `.txt` file that describes the grid, the clues, and the solution phrase. A welcome window lets the user pick a puzzle, and a single utility class parses the file and hands a fully-built `GameUI` to Swing's event-dispatch thread.

{{< raw >}}
<figure class="sc-fig">
<svg viewBox="0 0 720 360" xmlns="http://www.w3.org/2000/svg" role="img" aria-label="Data flow from the welcome window through Config and InfoExtractor, fanning out into the three game panels.">
  <defs>
    <marker id="ar-head" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="6" markerHeight="6" orient="auto-start-reverse">
      <path d="M0 0 L10 5 L0 10 Z" fill="#3d4fb0"/>
    </marker>
    <radialGradient id="pulse-grad" cx="50%" cy="50%" r="50%">
      <stop offset="0" stop-color="#3d4fb0"/>
      <stop offset="1" stop-color="#3d4fb0" stop-opacity="0"/>
    </radialGradient>
  </defs>
  <style>
    .ar-box { fill: #fff; stroke: rgba(15,15,15,0.14); stroke-width: 1; }
    .ar-box-prim { fill: #191c24; }
    .ar-pkg { fill: #e8eee0; stroke: rgba(15,15,15,0.10); stroke-dasharray: 3 4; }
    .ar-text { font-family: 'DM Sans', sans-serif; }
    .ar-title { font-size: 11px; font-weight: 700; fill: #191c24; }
    .ar-title-w { fill: #fff; }
    .ar-sub { font-size: 9.5px; fill: #8a857d; }
    .ar-tag { font-size: 8.5px; font-weight: 700; letter-spacing: 0.20em; fill: #3d4fb0; text-transform: uppercase; }
    .ar-arrow { stroke: #3d4fb0; stroke-width: 1.4; fill: none; }
    .ar-dashed { stroke: rgba(15,15,15,0.25); stroke-width: 1; fill: none; stroke-dasharray: 4 4; }

    @keyframes ar-pulse {
      0%   { offset-distance: 0%;   opacity: 0; }
      8%   { opacity: 1; }
      92%  { opacity: 1; }
      100% { offset-distance: 100%; opacity: 0; }
    }
    .ar-flow {
      offset-path: path('M134 90 C190 90, 200 162, 250 162');
      offset-rotate: 0deg;
      animation: ar-pulse 4.5s linear infinite both;
    }
    .ar-flow-2 {
      offset-path: path('M370 162 C400 162, 420 162, 450 162');
      animation: ar-pulse 4.5s linear infinite both;
      animation-delay: 1.4s;
    }
    .ar-flow-3a {
      offset-path: path('M570 162 C600 130, 605 110, 620 96');
      animation: ar-pulse 4.5s linear infinite both;
      animation-delay: 2.8s;
    }
    .ar-flow-3b {
      offset-path: path('M570 162 C605 162, 615 162, 632 162');
      animation: ar-pulse 4.5s linear infinite both;
      animation-delay: 3.0s;
    }
    .ar-flow-3c {
      offset-path: path('M570 162 C600 200, 605 220, 620 232');
      animation: ar-pulse 4.5s linear infinite both;
      animation-delay: 3.2s;
    }

    @media (prefers-reduced-motion: reduce) {
      .ar-flow, .ar-flow-2, .ar-flow-3a, .ar-flow-3b, .ar-flow-3c { animation: none; opacity: 0; }
    }
  </style>

  <rect fill="#f1f4ec" width="720" height="360"/>

  <!-- Package: ui -->
  <rect class="ar-pkg" x="40" y="40" width="190" height="280" rx="10"/>
  <text class="ar-text ar-tag" x="56" y="62">Package · ui</text>

  <!-- FileChooserUI -->
  <rect class="ar-box" x="56" y="74" width="158" height="40" rx="6"/>
  <text class="ar-text ar-title" x="68" y="92">FileChooserUI</text>
  <text class="ar-text ar-sub"   x="68" y="106">welcome window · pick a .txt</text>

  <!-- Config -->
  <rect class="ar-box" x="56" y="124" width="158" height="40" rx="6"/>
  <text class="ar-text ar-title" x="68" y="142">Config</text>
  <text class="ar-text ar-sub"   x="68" y="156">stores file path + solution</text>

  <!-- GameUI -->
  <rect class="ar-box ar-box-prim" x="56" y="232" width="158" height="56" rx="6"/>
  <text class="ar-text ar-title ar-title-w" x="68" y="252">GameUI</text>
  <text class="ar-text ar-sub" x="68" y="266" fill="#9d978b">creates three panels</text>
  <text class="ar-text ar-sub" x="68" y="278" fill="#9d978b">on the EDT (invokeLater)</text>

  <!-- Package: utility -->
  <rect class="ar-pkg" x="262" y="120" width="178" height="100" rx="10"/>
  <text class="ar-text ar-tag" x="278" y="142">Package · utility</text>
  <rect class="ar-box" x="278" y="152" width="146" height="50" rx="6"/>
  <text class="ar-text ar-title" x="290" y="170">InfoExtractor</text>
  <text class="ar-text ar-sub" x="290" y="184">parses txt → grid model</text>
  <text class="ar-text ar-sub" x="290" y="195">buffered file read</text>

  <!-- Package: functionality -->
  <rect class="ar-pkg" x="472" y="40" width="220" height="280" rx="10"/>
  <text class="ar-text ar-tag" x="488" y="62">Package · functionality</text>

  <!-- 3 panels -->
  <rect class="ar-box" x="488" y="74" width="188" height="44" rx="6"/>
  <text class="ar-text ar-title" x="500" y="92">CluesPanel</text>
  <text class="ar-text ar-sub" x="500" y="108">clues in the grid · left side</text>

  <rect class="ar-box" x="488" y="140" width="188" height="44" rx="6"/>
  <text class="ar-text ar-title" x="500" y="158">SquarePanel</text>
  <text class="ar-text ar-sub" x="500" y="174">playing grid · listeners attached</text>

  <rect class="ar-box" x="488" y="208" width="188" height="44" rx="6"/>
  <text class="ar-text ar-title" x="500" y="226">SolutionPanel</text>
  <text class="ar-text ar-sub" x="500" y="242">gray squares + Check button</text>

  <!-- Keyboards (functionality/keyboard sub-package indicated) -->
  <rect class="ar-box" x="488" y="266" width="92" height="38" rx="6"/>
  <text class="ar-text ar-title" x="500" y="282" font-size="10">PlainKeyboard</text>
  <text class="ar-text ar-sub" x="500" y="295">AZERTY</text>

  <rect class="ar-box" x="588" y="266" width="92" height="38" rx="6"/>
  <text class="ar-text ar-title" x="600" y="282" font-size="10">RandomKbd</text>
  <text class="ar-text ar-sub" x="600" y="295">4 + 1 keys</text>

  <!-- Arrows -->
  <path class="ar-arrow" d="M134 114 L134 124" marker-end="url(#ar-head)"/>
  <path class="ar-arrow" d="M134 164 C134 200, 200 168, 250 178" marker-end="url(#ar-head)"/>
  <path class="ar-arrow" d="M370 178 C420 178, 440 240, 480 240" marker-end="url(#ar-head)"/>
  <path class="ar-arrow" d="M214 260 L488 96" marker-end="url(#ar-head)" stroke-dasharray="2 3" opacity="0.55"/>
  <path class="ar-arrow" d="M214 260 L488 162" marker-end="url(#ar-head)" stroke-dasharray="2 3" opacity="0.55"/>
  <path class="ar-arrow" d="M214 260 L488 230" marker-end="url(#ar-head)" stroke-dasharray="2 3" opacity="0.55"/>

  <!-- Pulse dots travelling along the data path -->
  <circle class="ar-flow"  r="4" fill="#3d4fb0"/>
  <circle class="ar-flow-2" r="4" fill="#3d4fb0"/>
  <circle class="ar-flow-3a" r="4" fill="#3d4fb0"/>
  <circle class="ar-flow-3b" r="4" fill="#3d4fb0"/>
  <circle class="ar-flow-3c" r="4" fill="#3d4fb0"/>

  <!-- Footer hint -->
  <text class="ar-text ar-sub" x="40" y="340">Three packages, one direction: the txt input is parsed once, and the UI is assembled top-down.</text>
</svg>
<figcaption><strong>Figure 3</strong> · Top-level data flow. <code>FileChooserUI</code> writes the chosen file path into a <code>Config</code> properties bag, <code>InfoExtractor</code> reads it back and builds the model, then <code>GameUI</code> assembles the three panels on Swing's event-dispatch thread.</figcaption>
</figure>
{{< /raw >}}

Three packages, three responsibilities. Nothing crosses lanes — keyboards never know about file paths, panels never parse text, the utility package never imports Swing widgets it does not need.

## One keyboard at a time

The visible game has a small invariant that turned out to be the hardest part to enforce: **only one on-screen keyboard exists at any time**. Click a square, the keyboard appears. Click a different square, the old keyboard disappears *before* the new one shows up — even though Swing has happily allowed both to exist.

The first version of the code created keyboards but never disposed of them, so they piled up on the screen. The fix was to put a single `onscreenkeyboard` reference on the `TextBoxListener`. Whenever a click fires, that field is checked, the old window is disposed, and the new one is created and parked in the same slot.

{{< raw >}}
<figure class="sc-fig">
<svg viewBox="0 0 720 280" xmlns="http://www.w3.org/2000/svg" role="img" aria-label="Two-state animation showing that clicking square A pops up a keyboard, then clicking square B disposes the first keyboard and creates a new one tied to B.">
  <style>
    .kb-text { font-family: 'DM Sans', sans-serif; }
    .kb-h    { font-size: 10px; font-weight: 700; letter-spacing: 0.18em; fill: #8a857d; text-transform: uppercase; }
    .kb-tag  { font-size: 9.5px; font-weight: 700; letter-spacing: 0.18em; fill: #3d4fb0; text-transform: uppercase; }
    .kb-body { font-size: 11px; fill: #4a443c; }
    .kb-cell { stroke: rgba(15,15,15,0.20); }
    .kb-cell-w { fill: #fff; }
    .kb-cell-on { fill: rgba(201,119,58,0.20); stroke: #3d4fb0; stroke-width: 1.5; }
    .kb-letter { font-family: 'DM Serif Display', Georgia, serif; font-size: 18px; fill: #191c24; text-anchor: middle; }
    .kb-kbd { fill: #fff; stroke: rgba(15,15,15,0.10); }
    .kb-key { fill: #fafafa; stroke: rgba(15,15,15,0.10); }
    .kb-key-label { font-family: 'DM Sans'; font-size: 8px; fill: #2a2620; text-anchor: middle; font-weight: 600; }

    @keyframes kb-cellA-on {
      0%, 5% { opacity: 0; }
      6%, 48% { opacity: 1; }
      52%, 100% { opacity: 0; }
    }
    @keyframes kb-cellB-on {
      0%, 52% { opacity: 0; }
      54%, 95% { opacity: 1; }
      97%, 100% { opacity: 0; }
    }
    @keyframes kb-kbd-fly {
      0%, 4% { opacity: 0; transform: translate(220px, 200px); }
      8%, 46% { opacity: 1; transform: translate(120px, 168px); }
      50%, 53% { opacity: 0; transform: translate(120px, 168px); }
      57%, 95% { opacity: 1; transform: translate(420px, 168px); }
      98%, 100% { opacity: 0; }
    }
    @keyframes kb-trash {
      0%, 48% { opacity: 0; transform: translate(220px, 110px) scale(0.6); }
      50%, 55% { opacity: 1; transform: translate(220px, 110px) scale(1); }
      58%, 100% { opacity: 0; transform: translate(220px, 100px) scale(1.2); }
    }

    .kb-cellA-on { animation: kb-cellA-on 8s linear infinite both; }
    .kb-cellB-on { animation: kb-cellB-on 8s linear infinite both; }
    .kb-kbd-g    { animation: kb-kbd-fly 8s cubic-bezier(0.22,1,0.36,1) infinite both; }
    .kb-trash    { animation: kb-trash 8s linear infinite both; opacity: 0; }

    @media (prefers-reduced-motion: reduce) {
      .kb-cellA-on, .kb-cellB-on, .kb-kbd-g, .kb-trash { animation: none; opacity: 1; }
      .kb-kbd-g { transform: translate(220px, 200px); }
    }
  </style>

  <rect fill="#f1f4ec" width="720" height="280"/>

  <!-- Header -->
  <text class="kb-text kb-tag" x="40" y="36">TextBoxListener · one keyboard at a time</text>
  <text class="kb-text kb-body" x="40" y="56">Each square owns a listener. The listener keeps a single reference to the active keyboard,</text>
  <text class="kb-text kb-body" x="40" y="72">disposes it the next click, and parks the new one in its place.</text>

  <!-- Square A -->
  <g transform="translate(180, 116)">
    <rect class="kb-cell kb-cell-w" x="0" y="0" width="60" height="60"/>
    <rect class="kb-cell-on kb-cellA-on" x="0" y="0" width="60" height="60"/>
    <text class="kb-letter" x="30" y="38">A</text>
    <text class="kb-text kb-h" x="30" y="86" text-anchor="middle">Square A</text>
  </g>

  <!-- Square B -->
  <g transform="translate(480, 116)">
    <rect class="kb-cell kb-cell-w" x="0" y="0" width="60" height="60"/>
    <rect class="kb-cell-on kb-cellB-on" x="0" y="0" width="60" height="60"/>
    <text class="kb-letter" x="30" y="38">B</text>
    <text class="kb-text kb-h" x="30" y="86" text-anchor="middle">Square B</text>
  </g>

  <!-- Floating keyboard -->
  <g class="kb-kbd-g">
    <rect class="kb-kbd" x="0" y="0" width="180" height="80" rx="8"/>
    <g transform="translate(8, 10)">
      <rect class="kb-key" x="0"   y="0" width="18" height="18" rx="3"/><text class="kb-key-label" x="9" y="13">A</text>
      <rect class="kb-key" x="20"  y="0" width="18" height="18" rx="3"/><text class="kb-key-label" x="29" y="13">Z</text>
      <rect class="kb-key" x="40"  y="0" width="18" height="18" rx="3"/><text class="kb-key-label" x="49" y="13">E</text>
      <rect class="kb-key" x="60"  y="0" width="18" height="18" rx="3"/><text class="kb-key-label" x="69" y="13">R</text>
      <rect class="kb-key" x="80"  y="0" width="18" height="18" rx="3"/><text class="kb-key-label" x="89" y="13">T</text>
      <rect class="kb-key" x="100" y="0" width="18" height="18" rx="3"/><text class="kb-key-label" x="109" y="13">Y</text>
      <rect class="kb-key" x="120" y="0" width="18" height="18" rx="3"/><text class="kb-key-label" x="129" y="13">U</text>
      <rect class="kb-key" x="140" y="0" width="18" height="18" rx="3"/><text class="kb-key-label" x="149" y="13">I</text>
      <rect class="kb-key" x="10"  y="22" width="18" height="18" rx="3"/><text class="kb-key-label" x="19" y="35">Q</text>
      <rect class="kb-key" x="30"  y="22" width="18" height="18" rx="3"/><text class="kb-key-label" x="39" y="35">S</text>
      <rect class="kb-key" x="50"  y="22" width="18" height="18" rx="3"/><text class="kb-key-label" x="59" y="35">D</text>
      <rect class="kb-key" x="70"  y="22" width="18" height="18" rx="3"/><text class="kb-key-label" x="79" y="35">F</text>
      <rect class="kb-key" x="90"  y="22" width="18" height="18" rx="3"/><text class="kb-key-label" x="99" y="35">G</text>
      <rect class="kb-key" x="110" y="22" width="18" height="18" rx="3"/><text class="kb-key-label" x="119" y="35">H</text>
      <rect class="kb-key" x="130" y="22" width="18" height="18" rx="3"/><text class="kb-key-label" x="139" y="35">J</text>
      <rect class="kb-key" x="150" y="22" width="18" height="18" rx="3"/><text class="kb-key-label" x="159" y="35">K</text>
    </g>
    <text class="kb-text" font-size="8" fill="#8a857d" x="8" y="68">bound by listener to the active square</text>
  </g>

  <!-- Trash poof showing disposal -->
  <g class="kb-trash">
    <circle r="14" fill="rgba(201,119,58,0.18)" stroke="#3d4fb0" stroke-width="1.4"/>
    <path d="M-6 -2 L6 2 M-6 2 L6 -2" stroke="#3d4fb0" stroke-width="1.6" stroke-linecap="round"/>
    <text class="kb-text" font-size="9" font-weight="700" fill="#3d4fb0" x="0" y="32" text-anchor="middle">dispose()</text>
  </g>

  <!-- Footnote -->
  <text class="kb-text kb-h" x="40" y="252">Click A → keyboard appears under A.  Click B → A's keyboard is disposed, a fresh one appears under B.</text>
</svg>
<figcaption><strong>Figure 4</strong> · The "one-keyboard-at-a-time" invariant. The single mutable reference held by <code>TextBoxListener</code> is what makes this clean instead of leaking windows on every click.</figcaption>
</figure>
{{< /raw >}}

## An abstract `TextBox`, four concrete faces

The four square types are unified by an abstract base class. `TextBox` is responsible for the things every square shares — building the `JTextField`, exposing a hook for post-construction customisation (`afterEffects`), and reporting its own kind. Each subclass overrides only what makes it unique: colour, editability, and what kind of keyboard it summons on click.

{{< raw >}}
<figure class="sc-fig">
<svg viewBox="0 0 720 360" xmlns="http://www.w3.org/2000/svg" role="img" aria-label="Class inheritance diagram. Abstract TextBox is the parent of four concrete textboxes. PlainKeyboard is extended by RandomKeyboard.">
  <defs>
    <marker id="inh" viewBox="0 0 12 12" refX="11" refY="6" markerWidth="11" markerHeight="11" orient="auto-start-reverse">
      <path d="M0 0 L11 6 L0 12 Z" fill="#f1f4ec" stroke="#191c24" stroke-width="1.2"/>
    </marker>
  </defs>
  <style>
    .ih-box { fill: #fff; stroke: rgba(15,15,15,0.16); stroke-width: 1; }
    .ih-box-a { fill: #191c24; }
    .ih-text { font-family: 'DM Sans', sans-serif; }
    .ih-title { font-size: 11.5px; font-weight: 700; fill: #191c24; }
    .ih-title-w { fill: #fff; }
    .ih-sub { font-size: 9.5px; fill: #8a857d; }
    .ih-tag { font-size: 9px; font-weight: 700; letter-spacing: 0.18em; fill: #3d4fb0; text-transform: uppercase; }
    .ih-mod { font-size: 9px; font-weight: 700; letter-spacing: 0.18em; fill: rgba(255,255,255,0.55); text-transform: uppercase; }
    .ih-line { stroke: #191c24; stroke-width: 1; fill: none; }

    @keyframes ih-draw {
      from { stroke-dashoffset: 240; }
      to { stroke-dashoffset: 0; }
    }
    @keyframes ih-pop {
      0% { opacity: 0; transform: translateY(8px) scale(0.98); }
      100% { opacity: 1; transform: translateY(0) scale(1); }
    }
    .ih-line { stroke-dasharray: 240; stroke-dashoffset: 240; animation: ih-draw 1.6s 0.4s var(--ease, cubic-bezier(0.22,1,0.36,1)) forwards; }
    .ih-pop-1 { animation: ih-pop 0.7s 0.05s var(--ease, cubic-bezier(0.22,1,0.36,1)) both; }
    .ih-pop-2 { animation: ih-pop 0.7s 0.55s var(--ease, cubic-bezier(0.22,1,0.36,1)) both; }
    .ih-pop-3 { animation: ih-pop 0.7s 0.70s var(--ease, cubic-bezier(0.22,1,0.36,1)) both; }
    .ih-pop-4 { animation: ih-pop 0.7s 0.85s var(--ease, cubic-bezier(0.22,1,0.36,1)) both; }
    .ih-pop-5 { animation: ih-pop 0.7s 1.00s var(--ease, cubic-bezier(0.22,1,0.36,1)) both; }
    .ih-pop-6 { animation: ih-pop 0.7s 1.15s var(--ease, cubic-bezier(0.22,1,0.36,1)) both; }
    .ih-pop-7 { animation: ih-pop 0.7s 1.30s var(--ease, cubic-bezier(0.22,1,0.36,1)) both; }

    @media (prefers-reduced-motion: reduce) {
      .ih-line { stroke-dashoffset: 0; animation: none; }
      .ih-pop-1,.ih-pop-2,.ih-pop-3,.ih-pop-4,.ih-pop-5,.ih-pop-6,.ih-pop-7 { animation: none; opacity: 1; transform: none; }
    }
  </style>

  <rect fill="#f1f4ec" width="720" height="360"/>

  <!-- Left column: TextBox hierarchy -->
  <text class="ih-text ih-tag" x="40" y="34">Square hierarchy</text>

  <g class="ih-pop-1">
    <rect class="ih-box ih-box-a" x="120" y="48" width="200" height="50" rx="6"/>
    <text class="ih-text ih-mod" x="132" y="66">Abstract · TextBox</text>
    <text class="ih-text ih-title ih-title-w" x="132" y="84">createUI() · afterEffects()</text>
  </g>

  <path class="ih-line" d="M220 98 L220 132 L40 132 L40 162"/>
  <path class="ih-line" d="M220 132 L160 132 L160 162"/>
  <path class="ih-line" d="M220 132 L280 132 L280 162"/>
  <path class="ih-line" d="M220 132 L400 132 L400 162"/>

  <g class="ih-pop-2">
    <rect class="ih-box" x="0" y="162" width="100" height="64" rx="6"/>
    <rect x="0" y="162" width="100" height="6" rx="6" fill="#fff" stroke="rgba(15,15,15,0.16)"/>
    <text class="ih-text ih-title" x="12" y="190">PlainTextbox</text>
    <text class="ih-text ih-sub"   x="12" y="208">white · any letter</text>
  </g>

  <g class="ih-pop-3">
    <rect class="ih-box" x="120" y="162" width="100" height="64" rx="6"/>
    <rect x="120" y="162" width="100" height="6" rx="6" fill="#1a1715"/>
    <text class="ih-text ih-title" x="132" y="190">BlackTextbox</text>
    <text class="ih-text ih-sub"   x="132" y="208">blocker · no input</text>
  </g>

  <g class="ih-pop-4">
    <rect class="ih-box" x="240" y="162" width="100" height="64" rx="6"/>
    <rect x="240" y="162" width="100" height="6" rx="6" fill="#cfe4f2"/>
    <text class="ih-text ih-title" x="252" y="190">BlueTextbox</text>
    <text class="ih-text ih-sub"   x="252" y="208">hint · 4 + 1 keys</text>
  </g>

  <g class="ih-pop-5">
    <rect class="ih-box" x="360" y="162" width="100" height="64" rx="6"/>
    <rect x="360" y="162" width="100" height="6" rx="6" fill="#cfd2cb"/>
    <text class="ih-text ih-title" x="372" y="190">GrayTextbox</text>
    <text class="ih-text ih-sub"   x="372" y="208">solution row</text>
  </g>

  <!-- Right column: Keyboard hierarchy -->
  <text class="ih-text ih-tag" x="510" y="34">Keyboard hierarchy</text>

  <g class="ih-pop-6">
    <rect class="ih-box" x="510" y="48" width="170" height="60" rx="6"/>
    <text class="ih-text ih-title" x="524" y="68">PlainKeyboard</text>
    <text class="ih-text ih-sub" x="524" y="84">full AZERTY · base type</text>
    <text class="ih-text ih-sub" x="524" y="98">protected methods for override</text>
  </g>

  <path class="ih-line" d="M595 108 L595 162"/>

  <g class="ih-pop-7">
    <rect class="ih-box" x="510" y="162" width="170" height="60" rx="6"/>
    <text class="ih-text ih-title" x="524" y="182">RandomKeyboard</text>
    <text class="ih-text ih-sub" x="524" y="198">extends PlainKeyboard</text>
    <text class="ih-text ih-sub" x="524" y="212">only enabled = 4 random + answer</text>
  </g>

  <!-- Caption bar -->
  <line x1="40" y1="270" x2="680" y2="270" stroke="rgba(15,15,15,0.10)" stroke-width="1"/>
  <text class="ih-text ih-tag" x="40" y="294">Polymorphism in action</text>
  <text class="ih-text ih-sub" font-size="10.5" fill="#4a443c" x="40" y="312">SquarePanel holds a homogeneous array of TextBox references and asks each one to render itself.</text>
  <text class="ih-text ih-sub" font-size="10.5" fill="#4a443c" x="40" y="328">TextBoxListener maps a TextBoxType (enum) to a KeyboardType, so the right keyboard appears for the kind of square clicked —</text>
  <text class="ih-text ih-sub" font-size="10.5" fill="#4a443c" x="40" y="344">no <tspan font-family="JetBrains Mono, monospace">if/else</tspan> ladders, no <tspan font-family="JetBrains Mono, monospace">instanceof</tspan> checks.</text>
</svg>
<figcaption><strong>Figure 5</strong> · The class hierarchy. One abstract class plus an enum is enough to make the rest of the codebase agnostic to which specific kind of square it is dealing with.</figcaption>
</figure>
{{< /raw >}}

Two small details made this design pay off in practice:

- **`TextBoxInfo` instead of bare `JTextField`** — a wrapper that pairs the swing component with its `TextBoxType`, so the listener layer can route to the right keyboard with a single enum lookup. Without it, every listener would need to know about every subclass.
- **`tbToKeyboardMap`** in `TextBoxListener` — a `HashMap<TextBoxType, KeyboardType>`. Adding a new square type later becomes one row in the map, not a new branch in a switch statement scattered across files.

## OOP, applied — not performed

The original version of this code was six classes, mostly public fields, and one mega-class. The redesign was a deliberate effort to apply OOP principles where they actually do work, not as decoration:

| Concept | Where it lives |
| --- | --- |
| **Abstraction** | `TextBox` defines what every square *is* without saying what each *does*. |
| **Inheritance** | Four `*Textbox` subclasses; `RandomKeyboard extends PlainKeyboard`. |
| **Encapsulation** | Fields downgraded from `public` to `private`; `protected` where subclasses genuinely need access. |
| **Polymorphism** | `SquarePanel` iterates `TextBox[]` without knowing concrete types; `afterEffects()` is dispatched dynamically. |
| **Composition over inheritance** | `TextBoxInfo` wraps a Swing field with metadata rather than subclassing the Swing field itself. |
| **Single responsibility** | Three packages (`ui`, `functionality`, `utility`); 19 classes, none larger than a few dozen lines. |
| **Open/closed** | Add a new square type by writing one class and adding one map entry — no existing class changes. |

The end result is a codebase that fits on a single screen mentally: a parser, a model, three panels, a listener pair, and two keyboards. Time and space complexity are both **O(N×M)** in the grid size — there is no global state to keep in sync, no caches to invalidate.

## What I would do next

A few extensions the architecture is ready for, none of which require touching the core:

- **Dark mode**, by adding a sibling theme on top of the existing palette helpers — every UI class already reads its colours from one place.
- **Animated reveals** for the solution row, gated behind a flag on `SolutionListener`.
- **Save & resume** via serialising the `TextBoxInfo[]` array — the entire game state already lives in one place.
- **A second keyboard layout** (QWERTY) — drop in a new `KeyboardType` enum value, ship a new subclass of `PlainKeyboard`, and the listener picks it up automatically.

The point of all of this, in the end, is not the crossword. It is the discipline of treating a small problem as if it were a large one — drawing the package boundaries, writing the abstract class, picking the listener that holds the single mutable reference — so that when the problem actually does grow, none of the early decisions have to be undone.
