---
title: What I learned (the hard way) reviewing and refactoring my code
subtitle: An honest look at APIs that disappear, silent errors, and patches that end up weighing too much.
date: 2026-09-08
author: Raúl Gallego
tags: Swift, Producto, Refactorización
image: https://kontroldev.github.io/refactor-blog-card.svg
alt: Code editor showing the changes and checks of a refactor
---

# What I learned (the hard way) reviewing and refactoring my code

These past few days, I've thrown myself into something I'd been putting off for a while: doing a serious review of my Dragon Ball app project and my portfolio on GitHub Pages. It wasn't a quick four-line cleanup. It was more like opening the box and finding a chain of problems I hadn't seen coming. Here's the honest summary: what broke, why, and how I fixed it.

<nav class="article-toc" aria-label="Note contents">
<p class="article-toc-title">In this note</p>
<ol>
<li><a href="#when-the-api-disappears">When the API you depend on simply disappears</a></li>
<li><a href="#small-problems">The "small" problems that showed up on closer inspection</a></li>
<li><a href="#corrupted-css">A corrupted CSS file that almost went unnoticed</a></li>
<li><a href="#what-i-take-away">What I take away from all this</a></li>
</ol>
</nav>

<h2 id="when-the-api-disappears">When the API you depend on simply disappears</h2>

The Dragon Ball app started a while ago as a collaborative Git practice project in the MoureDev Discord community. Several of us built it together to learn how to work as a team with version control: branches, pull requests, and peer reviews. Over time, I realized the project needed a proper refactor, so these past few weeks I got to work on it in earnest.

You can check out the original project in the [Proyecto Dragon Ball Swift](https://github.com/kontroldev/Proyecto-Dragon-ball-Swift) repository.

For now, the changes from this review are only in my local copy. When I publish them, I'll do it on a new branch so they can be reviewed without interfering with my teammates' earlier work.

The first blow was discovering that the app had run out of data. One of my teammates had set up a custom API on Vercel for the project, and at some point that service stopped being available. No warning, no deprecation; one day it simply stopped responding.

This taught me something I already knew in theory but had never experienced in practice: **when your app depends on an API you don't control, that dependency is a silent point of failure**. There's no warning in Xcode telling you, "Hey, this is going to go down in three months."

The solution was to find a community-maintained alternative, `dragonball-api.com`, and migrate the data fetching there. But the migration wasn't just a URL change.

<h2 id="small-problems">The "small" problems that showed up on closer inspection</h2>

When I started reviewing the code for the migration, things that had been hidden for a long time began to surface:

- **Silently swallowed errors.** There were empty `catch` blocks and error variables that were left blank instead of propagating the real failure. In other words, when something failed, the app didn't know about it, and neither did I. Fixing this meant making real errors reach the interface instead of disappearing along the way.

- **Chained calls where they weren't needed.** To load favorites, the code fired off five network calls in a row, one per character, instead of requesting everything at once. It worked, but it was slow and fragile: if one failed, it dragged the others down with it. The solution was to centralize the request into a single call.

- **Pagination that didn't really paginate.** The new API only returns 10 results per page, but the code requested 58 at once, assuming they would all arrive. This required implementing real pagination, fetching the results in parallel instead of brute-forcing it.

- **A data model that didn't fit the new one.** The new API doesn't return exactly the same fields as the old one (for example, it doesn't include the character's planet). Instead of rewriting the entire visual layer that already worked, I built an adapter that translates the new model into the format the views already expected. It was more work at first, but it avoided touching code that didn't need to be touched.

- **Ghost files.** The most uncomfortable discovery: a handful of Swift files existed on disk, with code inside, but had never been added to the Xcode target. In other words, they had never been compiled or run, even though they seemed to be part of the project. I had to review them one by one and add them where they belonged.

None of these problems was very serious on its own. Together, they explained why the app felt unstable and why it was so hard to know what was going on when something failed.

<h2 id="corrupted-css">A corrupted CSS file that almost went unnoticed</h2>

The second front was my portfolio, built with Ignite and published on GitHub Pages. I wanted to center all the content and unify the visual style. At first glance, the result looked right, but when I reviewed the commit history, I found two underlying problems:

1. One of the commits had introduced binary corruption at the beginning of the `main.css` file. Just a few bytes out of place, invisible at a glance, but enough to make every CSS variable (colors, shadows, spacing) stop working in production.

2. Instead of editing the existing centering rules, new blocks had been added on top of them across different commits. The result was a CSS file with repeated rules that, in some cases, contradicted each other.

The solution wasn't to patch on top (which is exactly what had caused the problem), but to rewrite the entire file from scratch, clean and consistent. The lesson here was simple but important: **when something starts piling up patches on top of patches, it's often cheaper to stop and rewrite it properly than to keep stacking fixes**.

<h2 id="what-i-take-away">What I take away from all this</h2>

- The most dangerous bugs aren't the ones that visibly break the app, but the ones that stay quiet (an empty `catch`, a corrupted file that "half works").
- Depending on an external API without a plan B means accepting a risk that sooner or later will come due.
- Reviewing old code calmly, file by file, brings to light things you'd never have found while adding new features.
- Sometimes the elegant solution isn't the fastest one to write, but the one that keeps you from having to touch ten other places later (like the model adapter, instead of rewriting the whole UI).

There's still work ahead, especially deciding how to reorganize the wiki section by sagas, since the new API doesn't group characters that way. But the project now builds completely, it no longer swallows errors silently, and the portfolio finally looks the way I wanted it to.

If you're in the middle of a similar refactor: always review the `git log` carefully before assuming a file "is fine because it compiles." Sometimes that doesn't tell the whole story.
