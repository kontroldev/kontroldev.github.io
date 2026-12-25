---
title: Viñe, an app for enjoying your comic collection
subtitle: An app with a clear direction.
date: 2026-09-07
author: Raúl Gallego
tags: Viñe, Swift, SwiftUI, Producto
image: https://kontroldev.github.io/vine-blog-card.svg
alt: Cover image for Viñe, an app for enjoying your comic collection
---

# Viñe, an app for enjoying your comic collection

Viñe is an app for organizing comic collections, following series and upcoming releases, and importing and reading CBZ and PDF files. The project now has its own name and a clear direction.

<nav class="article-toc" aria-label="Note contents">
<p class="article-toc-title">In this note</p>
<ol>
<li><a href="#the-starting-point">The starting point</a></li>
<li><a href="#the-decisions">The decisions</a></li>
<li><a href="#development">Development</a></li>
<li><a href="#the-result-im-aiming-for">The result I'm aiming for</a></li>
<li><a href="#what-ive-learned-so-far">What I've learned so far</a></li>
</ol>
</nav>

<h2 id="the-starting-point">The starting point</h2>

A collection grows in many ways: single issues, ongoing series, upcoming releases, and digital files stored in different places. The idea behind Viñe is to bring all of that together in a native experience that's clear and enjoyable to use.

I don't want it to be just a list of titles. The goal is for it to help you understand what you have, what you're following, and what you want to read next.

<h2 id="the-decisions">The decisions</h2>

Viñe is built for the Apple ecosystem with Swift and SwiftUI. SwiftData handles the library, PDFKit and ImageIO help with the reading formats, and ZIPFoundation makes it possible to work with CBZ files. StoreKit 2 will be part of getting the app ready for sale.

The priority is for every technical decision to have a visible reason in the product: speed, privacy, a well-organized library, and a reading experience that feels natural.

<h2 id="development">Development</h2>

The work continues around three main areas:

- Organizing the collection and its series.
- Importing and reading comics in CBZ and PDF.
- Following upcoming releases without adding unnecessary complexity.

In future notes, I'll explain each of these parts separately, including the problems I run into and the decisions that change along the way.

<h2 id="the-result-im-aiming-for">The result I'm aiming for</h2>

Viñe should feel like an Apple app from the very first gesture: direct, fast, and careful with the details. This notebook will show the real process, not just the finished result.

<h2 id="what-ive-learned-so-far">What I've learned so far</h2>

Naming the project also helps define it. Viñe represents the app I want to build and share.
