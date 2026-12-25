---
title: How I use AI day to day (and why it doesn't do everything)
subtitle: From studying Swift to helping customers at MacService BCN: where I delegate and where I make the call.
date: 2026-09-28
author: Raúl Gallego
tags: Inteligencia artificial, Swift, Producto
image: https://kontroldev.github.io/ia-dia-a-dia-blog-card.png
alt: A desk with an open MacBook Pro running Xcode and ChatGPT, and a notebook with handwritten notes about using AI
---

# How I use AI day to day (and why it doesn't do everything)

I've been using AI every day for a while now, both at MacService BCN and in my Swift projects, as well as for my own learning. I want to share how I actually use it, not the commercial version where "AI does everything." Because that's not how it works, and I think the difference matters.

<nav class="article-toc" aria-label="Note contents">
<p class="article-toc-title">In this note</p>
<ol>
<li><a href="#learning-swift-with-ai">Learning Swift with AI</a></li>
<li><a href="#day-to-day-at-macservice-bcn">Day to day at MacService BCN</a></li>
<li><a href="#in-my-projects">In my projects</a></li>
<li><a href="#where-i-draw-the-line">Where I draw the line</a></li>
<li><a href="#what-has-changed-for-me">What has changed for me</a></li>
</ol>
</nav>

<h2 id="learning-swift-with-ai">Learning Swift with AI</h2>

I started studying Swift on my own, using Apple's resources. It's a slow but steady process. Later, I got into the Apple Coding Academy and took the Swift Developer Program (2024) course, which really opened my eyes, even before I was fully using AI.

When I started relying on AI to study, the easiest temptation was to ask it for the solution and copy it. You don't learn anything that way, so I decided to use it differently: I ask it for hints, not answers. I have it explain a concept with a simple example before showing me any syntax, and show me the "before and after" when I refactor something, so I understand why a change is better instead of just copying it.

It's slower than asking for the answer directly. It's also the only way things really stick.

By the end of that course, I had a local Swift model. I'll talk about that in detail in another blog post.

<h2 id="day-to-day-at-macservice-bcn">Day to day at MacService BCN</h2>

In my job at MacService BCN, I use AI to reply to customers: I start from a screenshot of the customer's email and my quick notes, and AI helps me turn that into a clear, direct reply. What I don't delegate is judgment: what to say, what to promise and what not to, and the tone I use with the customer. I decide all of that before writing my notes; AI just helps me put it into words.

<h2 id="in-my-projects">In my projects</h2>

In my projects, I mainly use it for two things: speeding up repetitive tasks and getting a second opinion before making an architecture decision. I explain the problem, let it suggest options, and I decide which one fits what I want to build. I understand every line of code that goes into the project before accepting it, because if I don't understand it, I can't maintain it or defend it in an interview.

<h2 id="where-i-draw-the-line">Where I draw the line</h2>

There are things I always do by hand, no exceptions:

- Understanding the code before accepting it, never pasting it blindly.
- Deciding the architecture and the product's priorities.
- Checking that nothing generated leaves a trace that shouldn't be there, like what happened recently with a commit that slipped through with an attribution I didn't want.

That last point was a wake-up call: using AI isn't just about writing faster, it's also about reviewing what comes out of that collaboration more carefully.

<h2 id="what-has-changed-for-me">What has changed for me</h2>

AI hasn't replaced anything I needed to learn. It has changed the pace: less time stuck on syntax questions or on the first draft of a text, and more time thinking about whether the underlying decision is the right one. That's how I want to keep using it.
