---
title: Vozenta: from a personal need to my next Mac app
subtitle: I started by transcribing my Swift classes and ended up preparing an app that transcribes audio and video locally, with no accounts or external servers.
date: 2026-12-16
author: Raúl Gallego
tags: Vozenta, Swift, Producto
image: https://kontroldev.github.io/vozenta-app-para-mac-blog-card.png
alt: Vozenta cover image with a MacBook showing the welcome screen “Transcribe audio y vídeo en tu Mac” (“Transcribe audio and video on your Mac”), the app icon, and two cards with the first sketches and the app's flow
---

# Vozenta: from a personal need to my next Mac app

Some projects are born because you want to create something new, and others because you need to solve a problem you have in your daily life.

Vozenta was born from the second.

## It all started while I was studying Swift

During my training in Apple Coding Academy's Swift Developer Program, taught by Julio César Fernández, I was looking for a way to get more out of the classes and the course materials.

I wanted to transcribe Julio's classes so I could provide that content as context to Claude and use it as a support tool for my training. That way, I could review concepts, clear up questions, and dig deeper into what I was learning.

To do that, I used a website that let me transcribe audio and video files. It worked, but it had its limitations and depended on an external service.

Until one day, tired of those limitations, I asked myself a question:

**Why don't I build my own Mac app?**

An app that would let me download Whisper models, transcribe the classes directly on my Mac, and get the text without signing up for any service or depending on the internet for transcription once the model was downloaded.

And that's how it all started.

At the time, I wasn't thinking about publishing an app on the App Store. I simply wanted to solve a personal need using what I was learning: Swift.

## Before opening Xcode

One of the things I've learned during my training with Julio César Fernández is that building an app isn't just about opening Xcode and starting to write code.

There's preliminary work that, although often invisible, is also part of software development.

I don't have twenty years of experience as an iOS developer, but that doesn't mean I can't apply the same methodologies and best practices that seasoned professionals use.

And that's exactly what I want to share in this article: my process.

At that point, the app wasn't even called Vozenta. Its original name was Transcribener.

The first thing I did was take the idea I had in my head and try to give it some structure.

## My first flowchart: Freeform

Before thinking about colors, icons, or interfaces, I needed to understand how the app should work.

What happens when the user selects a file? What happens if they haven't downloaded the transcription model? How do you get from an audio file to text that can be corrected and exported?

Those questions led to my first flowchart in Freeform.

<img src="/vozenta-diagrama.webp" alt="Original flowchart made in Freeform" class="article-image">

*My first flowchart in Freeform, back when Vozenta was still called Transcribener.*

It's not the most complex diagram in the world, and it wasn't meant to be. Its goal was to help me visualize how the app would work before I started building it.

Something as simple as this let me organize my ideas and start to understand what I needed to build.

## From Freeform to Figma

Once I had a reasonably clear idea of how it would work, it was time to think about how I wanted users to interact with the app.

So I opened Figma.

And that's where another adventure began.

I made sketches, changed screens, removed elements, added them back, and after what felt like two hundred sketches, I ended up keeping the ones that came closest to the app I had in my head.

<img src="/vozenta-bocetos.webp" alt="Vozenta's first original sketches in Figma" class="article-image">

*My first sketches in Figma, shaping the app before starting development in Xcode.*

These early designs already included some of the ideas I wanted to develop:

- A simple interface for importing audio and video files.
- Managing transcription models.
- Local processing.
- A transcription library.
- The ability to correct and export the text.
- A possible Pro version.

Obviously, not everything ended up exactly as I imagined it in those first sketches.

But that's part of the process too. Designing an app in Figma is one thing; getting everything to work once you start writing code is something very different.

## And now, it's time to open Xcode

With my ideas a bit more organized, plus the diagrams and the first designs, it was time to get to work.

Open Xcode and start turning all of that into a real app.

During development, I've been learning, running into problems, changing decisions, and discovering things I hadn't considered at the beginning.

Little by little, the tool I'd created to transcribe my Swift classes started turning into something more.

The best part is that I was building an app that helped me study the very language I was using to build it.

Swift helping me learn Swift.

## What if I shared it with others?

After using the app for a while and seeing how useful it was for my training, I asked myself another question:

**If it's working so well for me, why not offer it to other people too?**

I'm aware that there are other apps that do very similar things. I'm not claiming to have invented anything new.

But Vozenta means a lot to me.

Not only because it was born from a real need, but because it's a project where I've been able to apply the whole development process I learned during my training.

From the first flowcharts and the sketches in Figma to development in Xcode, along with all the small decisions you have to make to turn an idea into an app.

And above all, I wanted to keep what led me to create it in the first place: an app that could transcribe audio and video locally, without needing to create an account and without having to send my files to external servers to transcribe them.

## From Transcribener to Vozenta

What started as a small private tool for reviewing my Swift classes ended up with its own identity, its own name, and a new purpose.

Today, as I write these lines, Vozenta is already in beta through TestFlight, with in-app purchases ready.

Who would have thought, when I was making those first diagrams and sketches, that I'd end up preparing this app for release?

There's still work to do, things to improve, and surely plenty of mistakes to learn from.

But looking back at those first Figma sketches, knowing that today I have a working app, is one of the most satisfying parts of this whole process.

## Much more than writing code

I wanted to write this article because we often share our apps once they're finished, but we rarely show everything that's behind them.

The diagrams, the sketches, the doubts, the decisions, the changes, and the hours of learning.

I haven't been building apps for twenty years. I still have a lot to learn, and that's exactly what I love about this journey.

But every project lets me put what I've learned into practice and keep growing as a developer.

I also want to thank Julio César Fernández and Apple Coding Academy, not just for teaching me Swift, but for teaching me to approach building an app long before opening Xcode.

Vozenta is, in part, the result of that learning.

The funny thing about this whole story is that I started building an app to help me study Swift and ended up learning even more Swift by building it.

And that, regardless of how Vozenta does when it reaches the App Store, has already made it worthwhile.

See you in the next article.

**We keep learning. We keep building.**

*KontrolDev*
