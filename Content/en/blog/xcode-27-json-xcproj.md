---
title: Xcode changes under the hood: the new JSON-based project format is here
subtitle: The new .xcproj file aims to simplify changes in Git and make life easier for coding agents.
date: 2026-09-20
author: Raúl Gallego
tags: Xcode, Swift, Git, Inteligencia artificial
image: https://kontroldev.github.io/xcode-27-json-xcproj.png
alt: Editorial illustration of a JSON file organizing the configuration of an Xcode project
---

# Xcode changes under the hood: the new JSON-based project format is here

If you're learning to develop for Apple platforms, sooner or later you'll run into a file that seems to have a life of its own: `project.pbxproj`. Xcode usually manages it without us having to worry about it. That changes when we review changes in Git or try to resolve a conflict inside the project.

With the **Xcode 27.2 beta**, Apple introduces an alternative: a JSON-based configuration file with the `.xcproj` extension. It isn't a new way to write Swift apps, but a different way to store **how a project is organized and configured**.

<nav class="article-toc" aria-label="Note contents">
<p class="article-toc-title">In this note</p>
<ol>
<li><a href="#what-exactly-changes">What exactly changes?</a></li>
<li><a href="#a-change-you-notice-in-git">A change you notice when working with Git</a></li>
<li><a href="#what-does-it-have-to-do-with-coding-agents">What does it have to do with coding agents?</a></li>
<li><a href="#how-do-you-turn-it-on">How do you turn it on?</a></li>
<li><a href="#a-small-file-an-interesting-change">A small file, an interesting change</a></li>
</ol>
</nav>

<h2 id="what-exactly-changes">What exactly changes?</h2>

The project still has the `.xcodeproj` extension. What changes is inside: the traditional configuration file, `project.pbxproj`, can be replaced with `project.xcproj`.

Apple describes the new format as smaller, hierarchical, and easier to read. According to its documentation, Xcode 27 and later support both formats; starting with Xcode 27.2, the new format becomes the default for new projects.

This doesn't mean we need to migrate projects that already work right away. We can keep the previous format and decide when it makes sense to switch.

<h2 id="a-change-you-notice-in-git">A change you notice when working with Git</h2>

When we modify a project in Xcode, Git records the differences in its files. With the traditional format, figuring out which part of the configuration changed can be tricky, and conflicts between branches can be especially painful.

The new format aims to make changes easier to read and better isolated. Apple points out that this makes it easier to review diffs before making a *commit* and reduces the chance of conflicts when merging branches.

That doesn't mean Git will magically solve every problem. But a clearer file can save us from wasting time deciphering changes that have nothing to do with the code we were writing.

<h2 id="what-does-it-have-to-do-with-coding-agents">What does it have to do with coding agents?</h2>

This is the part that interests me most. Apple specifically mentions that the new format makes it easier for **coding agents** to edit a project's configuration.

An agent can help us write Swift, but working on an app also means understanding its files, its *targets*, and its build settings. If the configuration has a clearer structure, these tools can read and modify it with less friction.

That doesn't remove the need to review their changes, build the app, or run tests. Checking the result is still our responsibility. What's interesting is that Xcode isn't just adding assistants: it's also adapting parts of the project itself to work better with them.

<h2 id="how-do-you-turn-it-on">How do you turn it on?</h2>

According to Apple's documentation, for an existing project we can select it in the **Project Navigator**, open the **File Inspector**, and choose **JSON** from the **Project Format** menu under **Project Document**. Xcode then replaces the previous configuration file with the new one.

Before trying it on an important project, it's a good idea to confirm which version of Xcode the whole team is using and to commit your changes to Git. That way, it'll be easier to review what changed and roll back if needed.

<h2 id="a-small-file-an-interesting-change">A small file, an interesting change</h2>

I haven't tried this format on one of my own projects yet, so I'd rather wait until I've used it before drawing conclusions about how it behaves day to day.

Still, I think it's a new feature worth paying attention to: a project's structure is also part of the development experience. If it's easier for us to understand, easier to review in Git, and more accessible to agents, everybody wins.

Sometimes the important changes in Xcode aren't in a new API or a spectacular interface. Sometimes they're in that file we only looked at when something broke.

## Sources

- [Apple Developer — Updating your Xcode project configuration file format](https://developer.apple.com/documentation/xcode/updating-your-xcode-project-configuration-file-format)
- [Apple Developer — Xcode 27.2 Beta Release Notes](https://developer.apple.com/documentation/xcode-release-notes/xcode-27_2-release-notes)
- [Apple Developer — What's new in Xcode](https://developer.apple.com/xcode/whats-new/)
