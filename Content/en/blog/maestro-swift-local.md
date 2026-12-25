---
title: My Swift teacher, available 24/7 and running locally
subtitle: How I set up an AI model specialized in Swift on my Mac, powered by the official Swift 6.4 documentation and my course materials, without anything leaving my computer.
date: 2026-10-06
author: Raúl Gallego
tags: Swift, Inteligencia artificial, Apple Silicon
image: https://kontroldev.github.io/maestro-swift-local-blog-card.png
alt: A MacBook Pro running LM Studio with the Qwen2.5-Coder-7B-Swift model answering with sources from Swift 6.4 and SDP 2024, next to a robot wearing a graduation cap and Swift books
---

# My Swift teacher, available 24/7 and running locally

I was lucky enough to be accepted into the Apple Coding Academy and take the Swift Developer Program 2024 course. And no, this isn't a paid opinion: many of my classmates could say exactly the same thing. The course was amazing.

That's where I learned Swift with my teacher, Julio César Fernández. But Julio, like anyone, wasn't available at three in the morning when I got stuck on an `async` that wouldn't compile. So I wondered whether I could have something similar to that guidance around the clock, running locally: without sending my code to any server, without depending on the internet, and without subscriptions.

It's possible. It doesn't replace a real teacher (nor is it meant to), but as a study buddy that answers in the style and with the examples from my course, it works wonderfully. This tutorial is designed for machines with at least 24 GB of RAM; I set it up on my MacBook Pro with M5 Pro.

<nav class="article-toc" aria-label="Note contents">
<p class="article-toc-title">In this note</p>
<ol>
<li><a href="#what-were-going-to-build">What we're going to build</a></li>
<li><a href="#step-1-the-model">Step 1: The model</a></li>
<li><a href="#step-2-gather-the-knowledge">Step 2: Gather the knowledge</a></li>
<li><a href="#step-3-load-it-into-lm-studio">Step 3: Load it into LM Studio</a></li>
<li><a href="#step-4-the-system-prompt">Step 4: The system prompt</a></li>
<li><a href="#step-5-recommended-settings">Step 5: Recommended settings</a></li>
<li><a href="#managing-memory">Managing memory</a></li>
<li><a href="#how-to-check-that-it-works">How to check that it works</a></li>
<li><a href="#whats-next">What's next?</a></li>
</ol>
</nav>

<h2 id="what-were-going-to-build">What we're going to build</h2>

```text
LM Studio (on your Mac)
  ├─ A model specialized in Swift (7B, quantized)
  └─ Your own knowledge (RAG):
       ├─ Official Swift 6.4 documentation
       └─ SDP 2024 course materials
```

Everything runs on `localhost`. Neither your code nor the documentation leaves your Mac.

<h2 id="step-1-the-model">Step 1: The model</h2>

I chose **Qwen2.5-Coder-7B-Swift-Lm**, a community fine-tune based on Qwen2.5-Coder-7B-Instruct and focused on modern Swift: SwiftUI, concurrency, actors, `Sendable`, `@Observable`, AppKit, and Combine.

The important thing is the version: quantized, in **Q4_K_M**. The F16 variant is around 15 GB, too much to run LM Studio, Xcode, Simulator, and the browser at the same time. In Q4, it takes up a fraction of that and leaves plenty of memory free.

You can download it from LM Studio, in the **Discover** tab.

<h2 id="step-2-gather-the-knowledge">Step 2: Gather the knowledge</h2>

A model can't know something as recent as Swift 6.4 from memory, and it doesn't know my classes either. Instead of retraining it, I used RAG: before answering, the model checks my documents. I gave it three kinds of material:

- **Official Swift 6.4 documentation:**
  - The Language Guide from `swiftlang/swift-book` (`TSPL.docc/LanguageGuide`).
  - The Swift Evolution proposals marked as *Implemented (Swift 6.4)*, not the entire history.
  - The official `CHANGELOG.md`.
- **The class transcripts** from SDP 2024.
- **The code the instructor wrote** during the course.

That last part is what turns it into "my Julio": when I ask it something, it can draw on how the topic was explained in class and on the real code we wrote.

I organized it like this, with one file per topic:

```text
~/SwiftRAG/
├── Docs-Swift-6.4/
│   ├── LanguageGuide/
│   ├── SwiftEvolution-6.4/
│   └── CHANGELOG.md
└── SDP-2024/
    ├── Transcripts/
    └── Instructor-code/
```

Small files with descriptive names work best in a RAG setup, and they help LM Studio cite the exact source.

<h2 id="step-3-load-it-into-lm-studio">Step 3: Load it into LM Studio</h2>

LM Studio has built-in RAG ("Chat with Documents"), but it only recognizes `.docx`, `.pdf`, and `.txt`. Neither `.md` nor `.swift` files work as is. The solution is to copy them with a `.txt` extension, since both are plain text:

```bash
cd ~/SwiftRAG
find . \( -name "*.md" -o -name "*.swift" \) -exec sh -c 'cp "$1" "$1.txt"' _ {} \;
```

This adds `.txt` to the end of the name (`Closures.md.txt`, `ContentView.swift.txt`), so you can tell at a glance what each file was, and it keeps the originals.

Then, in LM Studio:

1. Load the model and open a new conversation.
2. Click the paperclip next to the message field, or drag the files into the chat window.
3. Select the `.txt` files from your `~/SwiftRAG` folder.
4. Since the whole set doesn't fit in the model's context, LM Studio automatically switches to RAG mode: it splits, indexes, and retrieves the relevant chunks for each question.
5. Check the citations it shows with each answer: they tell you which file and which chunk it used.

<h2 id="step-4-the-system-prompt">Step 4: The system prompt</h2>

This is the base prompt I used:

> You are a senior developer specializing in Swift and iOS. Always prioritize the provided documentation over your training knowledge. If the documentation contradicts what you remember, use the documentation. If an API or behavior doesn't appear in the available sources, say so clearly and don't make anything up.

With material from two different periods (a 2024 course and Swift 6.4 documentation), it's a good idea to add a line so it doesn't mix versions without telling you:

> If the course material differs from the official Swift 6.4 documentation, point it out and tell me what the current approach is.

And if you want it to be more of a teacher than a problem solver:

> When I ask you a learning question, guide me with hints and a simple example before giving me the complete solution.

<h2 id="step-5-recommended-settings">Step 5: Recommended settings</h2>

- **Context Length:** between 8192 and 16384 tokens. A bigger window means more RAM, and you don't need it for one-off questions.
- **Temperature:** between 0.2 and 0.3, for consistent, non-creative technical answers.
- **GPU Offload:** on Apple silicon, LM Studio uses Metal automatically; with a 7B model in Q4, you don't need to touch it.

<h2 id="managing-memory">Managing memory</h2>

With the model and the index loaded, memory usage is moderate and leaves room to work. Even so:

- Avoid having two iOS simulators open at the same time.
- Close heavy browser tabs while you build.
- If your Mac starts using swap, lower the Context Length first before switching models.

<h2 id="how-to-check-that-it-works">How to check that it works</h2>

- Ask about an API from a specific Swift 6.4 proposal (for example, the borrow accessors from SE-0507) and check that it cites the right file.
- Ask about a topic that was covered in class and see whether it retrieves the transcript or the instructor's code.
- Ask about something that isn't in your folder and confirm that it says it can't find it instead of making it up.

<h2 id="whats-next">What's next?</h2>

With this setup, I can now ask it questions and get help with code from the LM Studio chat, at any time of day. In the next article, I explain how I connected this same model to Xcode so I can use it without leaving the editor.
