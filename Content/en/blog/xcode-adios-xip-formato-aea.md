---
title: Goodbye to .xip: what changes when you install Xcode
subtitle: Apple is introducing a new distribution format for its development environment. What does this change mean for iOS developers?
date: 2026-12-25
author: Raúl Gallego
tags: Xcode, Apple, Desarrollo
image: https://kontroldev.github.io/xcode-xip-aea-blog-card.png
alt: “Goodbye to .xip” cover showing the Xcode icon above two files joined by an arrow: a gray .xip file on the left and a blue .aea file on the right
---

# Goodbye to .xip: what changes when you install Xcode

With the arrival of **Xcode 27.3**, Apple announced a change that could easily go unnoticed among this release's new features, but it deserves our attention: the end of the `.xip` format as the way Xcode is distributed.

From now on, Apple is betting on **Apple Encrypted Archive** (`.aea`), and Xcode 27.3 is the last version available in the old format.

<nav class="article-toc" aria-label="Note contents">
<p class="article-toc-title">In this note</p>
<ol>
<li><a href="#what-exactly-changes">What exactly changes?</a></li>
<li><a href="#does-it-affect-me">Does it affect me if I develop on my own Mac?</a></li>
<li><a href="#how-to-extract">How do you extract the new format?</a></li>
<li><a href="#what-to-review">What should we review?</a></li>
<li><a href="#my-take">My take</a></li>
</ol>
</nav>

<h2 id="what-exactly-changes">What exactly changes?</h2>

Until now, when we downloaded Xcode directly from Apple's developer portal, we were used to getting a `.xip` file that we had to extract before we could use the app.

With the new `.aea` format, the extraction process changes.

| Until now | New format |
|---|---|
| XIP | AEA |
| `.xip` | `.aea` |
| `xip` | `archiveutil` |

<h2 id="does-it-affect-me">Does it affect me if I develop on my own Mac?</h2>

It depends on how you install Xcode.

If you usually download and update Xcode from the Mac App Store, you shouldn't notice any changes to your workflow.

However, if you download versions directly from Apple Developer, work with several versions of Xcode, or automate its installation with scripts, it's worth getting familiar with the new format.

This change also doesn't mean we need to modify our Swift code or the projects we've already built.

<h2 id="how-to-extract">How do you extract the new format?</h2>

Apple says that to extract it from Terminal, we need to use the subcommand:

`archiveutil extractXcodeAEA`

We should also keep in mind that Xcode 27.3 requires **macOS Tahoe 26.6 or later**.

<h2 id="what-to-review">What should we review?</h2>

This is a good time to review a few parts of our development environment:

- Scripts that download and install Xcode.
- Tools for managing multiple versions.
- CI/CD automation.
- Cleanup scripts that look for `.xip` files.
- Setup documentation for our projects.

This is especially true if we manage several versions of Xcode or use automated build environments.

<h2 id="my-take">My take</h2>

As developers, we tend to focus on what's new in Swift, SwiftUI, and the new frameworks Apple adds to its ecosystem.

However, it's also important to pay attention to how the tools we use every day evolve.

The move from XIP to AEA isn't a revolution in how we write code, but it is a reminder that keeping our development environment up to date goes far beyond installing the latest version of Xcode.

Small changes like this can make the difference between an environment that's ready to evolve and one that starts causing problems with every update.

## Official references

- [Apple Developer — Xcode 27.3 Release Notes](https://developer.apple.com/documentation/xcode-release-notes/xcode-27_3-release-notes)
- [Apple Developer — Xcode: SDKs and system requirements](https://developer.apple.com/xcode/system-requirements)
