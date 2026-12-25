---
title: My Swift teacher, available 24/7 and running locally (part 2): connecting it to Xcode
subtitle: How to bring the AI model I set up in LM Studio straight into Xcode, without relying on the cloud and without leaving my development environment.
date: 2026-10-25
author: Raúl Gallego
tags: Swift, Xcode, Inteligencia artificial
image: https://kontroldev.github.io/maestro-swift-local-xcode-blog-card.png
alt: A MacBook Pro with the LM Studio local server running next to Xcode, where the Coding Intelligence panel explains an async throws function, with a Swift mug and a notebook with the list LM Studio → Xcode
---

# My Swift teacher, available 24/7 and running locally (part 2): connecting it to Xcode

In the [first part of this adventure](/en/blog/maestro-swift-local/), I set up my own Swift teacher with LM Studio, an artificial intelligence model running on my Mac, and the material I study with: Swift documentation, the Swift Developer Program 2024, and examples from my course.

It worked, but there was a small problem: every time I had a question while coding, I had to leave Xcode, open LM Studio, explain the context, and copy and paste code. It wasn't the end of the world, but when you're trying to understand why a function uses `async`, why an error appears, or how a SwiftUI property works, constantly switching windows breaks your flow.

So I asked myself a question:

**What if I could talk to my Swift teacher directly from Xcode?**

I figured I'd need to build an integration or set up an intermediate server. But it turns out Xcode already lets you connect to locally hosted models. And that's where this second part began.

<nav class="article-toc" aria-label="Note contents">
<p class="article-toc-title">In this note</p>
<ol>
<li><a href="#what-were-going-to-achieve">What we're going to achieve</a></li>
<li><a href="#what-we-need">What we need</a></li>
<li><a href="#step-1-lm-studio-server">Step 1: Start the LM Studio server</a></li>
<li><a href="#step-2-check-that-it-responds">Step 2: Check that our model responds</a></li>
<li><a href="#step-3-connect-to-xcode">Step 3: Connect LM Studio to Xcode</a></li>
<li><a href="#step-4-talk-to-the-teacher">Step 4: Talk to our teacher from Xcode</a></li>
<li><a href="#privacy">What about privacy?</a></li>
<li><a href="#not-everything-is-perfect">Not everything is perfect</a></li>
<li><a href="#where-is-my-documentation">Where's my documentation?</a></li>
<li><a href="#next-step">The next step: connecting my documentation too</a></li>
<li><a href="#my-goal">My goal isn't for AI to code for me</a></li>
</ol>
</nav>

<h2 id="what-were-going-to-achieve">What we're going to achieve</h2>

The goal is for Xcode to communicate directly with the AI model we have running in LM Studio.

The connection is pretty simple:

```text
Xcode
  │
  ▼
Coding Intelligence
  │
  ▼
LM Studio (localhost:1234)
  │
  ▼
Swift 7B model
  │
  ▼
Answer inside Xcode
```

The interesting part is that we don't need to upload our project to any external service to use this assistant.

If we configure LM Studio to listen only on `localhost` and use the local provider, this model's requests are processed on our Mac.

I find this especially appealing: being able to use artificial intelligence to learn programming without constantly relying on cloud services.

That said, there's an important difference: we're connecting a **chat model**, not installing an agent that can control all of Xcode on its own.

<h2 id="what-we-need">What we need</h2>

Before we start, these are the ingredients:

- **LM Studio**, with our model downloaded and running. If you haven't set it up yet, you can follow the [first part of the article](/en/blog/maestro-swift-local/).
- **A version of Xcode that includes Coding Intelligence and the option to add a local chat provider.** The names of some controls may vary between versions.
- **A Mac with plenty of memory.** Even though it's a 7B model, in practice it takes up quite a bit more than you'd expect (I explain what happened to me below). I use it on a MacBook Pro with M5 Pro.
- **A little patience.** Local models depend heavily on hardware. They won't always respond as fast as a cloud service.

In my case, what interests me most is being able to ask questions about Swift, SwiftUI, and Swift Concurrency without leaving the editor.

<h2 id="step-1-lm-studio-server">Step 1: Start the LM Studio server</h2>

The first thing is to make LM Studio able to receive requests from another app.

To do that:

1. Open LM Studio.
2. Load our model.
3. Go to the **Developer** tab.
4. Turn on **Start Server**.
5. Check that the server is running on port `1234`.
6. When loading the model, review the **context length**. Xcode can send quite a lot of code with each request, and if it's too short, answers get cut off or lose information. But the larger it is, the more memory it uses.

The usual address is:

`http://localhost:1234`

LM Studio includes an OpenAI-compatible API. This means other apps can communicate with our model through HTTP requests, using well-known endpoints.

The two we care about most are:

```text
GET  /v1/models
POST /v1/chat/completions
```

The first lets you list the available models, and the second lets you send conversations and receive answers.

And no, this doesn't mean we're using OpenAI's servers. We're only using a compatible API format.

For security, we'll keep the server limited to our own computer, without turning on the option to share it over the local network.

<h2 id="step-2-check-that-it-responds">Step 2: Check that our model responds</h2>

Before opening Xcode, I like to check that each piece works on its own.

It's a very useful habit when you're learning to program: **if something fails, it's better to know where the problem is before you start changing settings blindly.**

Open Terminal and run:

```bash
curl http://localhost:1234/v1/models
```

If everything is set up correctly, you'll get a JSON response with information about the available models.

For example, you'll find an identifier similar to this one:

```json
{
  "data": [
    {
      "id": "your-model-identifier",
      "object": "model"
    }
  ]
}
```

The exact name will depend on the model you have loaded.

If you get the response, you know the server is listening and that you can communicate with it.

If a connection error appears, check that LM Studio is still open, that the server is started, and that you're using the right port.

<h2 id="step-3-connect-to-xcode">Step 3: Connect LM Studio to Xcode</h2>

Now comes the most interesting part.

Open Xcode and follow these steps:

1. Go to **Xcode → Settings**.
2. Open **Intelligence**.
3. In the chat section, click **Add a Chat Provider**.
4. Select **Locally Hosted**.
5. Enter port `1234`.
6. Add a description, for example `My Swift teacher - LM Studio`.
7. Click **Add** to save the configuration.

Xcode uses the Chat Completions API to communicate with the local server.

In other words, Xcode doesn't need to know how our model works internally. It only needs to know where it's listening and how to send it questions.

This is one of the things I love most about software development: when different tools use compatible standards, integrating systems can be much simpler than you'd imagine.

<h2 id="step-4-talk-to-the-teacher">Step 4: Talk to our teacher from Xcode</h2>

With the server started and the provider added, open one of your Swift projects.

You can open the coding assistant by pressing:

`⌘ + 0`

In the conversations bar, click **New Conversation** and select your local model in the **Chat** section. You can also open the assistant with the **Coding Assistant** button.

And now we can start asking it things while we work.

For example, imagine we're studying Swift Concurrency and come across this function:

```swift
func fetchUsers() async throws -> [User] {
    try await service.fetchUsers()
}
```

We could ask it:

> I'm learning Swift Concurrency. Explain what `async`, `throws`, and `await` do in this function. I want to understand it step by step, with simple examples and without changing the code.

I find this way of using artificial intelligence much more interesting than asking it to write an entire function for us.

Because there's a huge difference between getting code to work and truly understanding why it works.

And if I want to work professionally in iOS development, the second one seems essential to me.

We can also take advantage of the relevant context Xcode provides to the assistant. Depending on how we organize the conversation, we can reference specific files and symbols in the project.

That doesn't mean the model will automatically know every corner of our app, but it does let us skip some of the copying and pasting.

<h2 id="privacy">What about privacy?</h2>

One of the reasons I started looking into local models was to have more control over my data.

In this setup, Xcode sends requests to the LM Studio server running on our Mac.

The model processes the information locally and returns the answer to the editor.

If we're using only this provider and the server isn't exposed to the network, we don't need to send those requests to an external AI provider.

That doesn't mean every feature in Xcode or macOS works offline. The privacy we're describing applies to this specific flow between Xcode and LM Studio.

And, of course, we're still responsible for reviewing the code we share with any tool.

<h2 id="not-everything-is-perfect">Not everything is perfect: some things to keep in mind</h2>

There are several points worth knowing before you start using this setup every day.

**Performance depends on your Mac, and you'll feel the memory usage.** In my case, loading the model took about 14 GB of additional memory, quite a bit more than the size of a 7B model suggests. With other apps open, the system started using swap, and you could feel it in how smoothly things ran.

**I still need to confirm my model's exact quantization.** Before loading it, it's worth checking the **quantization** (the lighter it is, the less memory it uses) and the **context length**, and confirming in Activity Monitor that no more than one model is loaded.

**The context window also matters.** If Xcode sends a lot of code snippets, the model can run out of room to process them. We already saw in Step 1 where to adjust it; you'll need to adapt it to the model and the resources available.

**The model can be wrong.** Especially when we're working with recent versions of Swift or with APIs that have changed. Just because an answer sounds convincing doesn't mean it's correct.

That's why my approach is still the same: ask, check against the official documentation, test in Xcode, and understand what I'm doing.

<h2 id="where-is-my-documentation">The limitation we shouldn't overlook: where's my documentation?</h2>

This is where an important difference from the first part of the article comes up.

When I set up LM Studio, I added Swift documentation, Swift Developer Program 2024 material, and code examples so I could ask questions about them.

However, **the documents added to the LM Studio chat aren't automatically carried over to the requests that come from Xcode**.

The document lookup system, or RAG, works inside the LM Studio conversation where it's configured.

When we use Xcode through the API, our model receives the instructions and context Xcode provides, but it doesn't automatically inherit that whole document library.

This means that if I want to ask a question specifically about the explanations from my classes, I'll still need to use the LM Studio environment where I've added that material.

And this is where an idea for the future comes in.

<h2 id="next-step">The next step: connecting my documentation too</h2>

What if we could get Xcode not only to talk to our model, but also to look things up in all our Swift documentation?

The architecture could look something like this:

```text
Xcode
  │
  ▼
Local proxy
  │
  ├── Searches my documentation
  │       │
  │       ▼
  │   Retrieves useful snippets
  │
  ▼
Adds context to the request
  │
  ▼
LM Studio
  │
  ▼
Swift 7B model
  │
  ▼
Answer in Xcode
```

The idea would be to create a small intermediate service that receives questions from Xcode, searches my documents for relevant information, and adds those snippets before sending the request to the model.

It wouldn't need to be complicated infrastructure, although the information search, API compatibility, and context limits would all need to be handled properly.

For now, it's an idea for a possible third part.

First, I'd rather see how well the direct connection between Xcode and LM Studio covers my real needs.

After all, I'm also learning that you don't always need to build the most complex solution. Sometimes the smart thing is to start simple and improve only what you actually need.

<h2 id="my-goal">My goal isn't for AI to code for me</h2>

When I started studying Swift, one of the things I missed most was being able to ask why something worked a certain way without losing track of what I was doing.

With a local assistant built into Xcode, that help is much closer to where I'm actually learning: the code editor.

It doesn't replace my teacher, or Apple's official documentation, and certainly not the hours I need to spend practicing, making mistakes, and trying again.

But it can become one more tool for continuing to move forward.

**Because my goal isn't for artificial intelligence to write Swift for me. My goal is to learn to write it a little better every day.**

And if I can do that with a model running on my own Mac, even better.

If the proxy idea works out, I'll see you in part three.

---

### Resources and documentation

- [Part one: My Swift teacher, available 24/7 and running locally](/en/blog/maestro-swift-local/)
- [Apple Developer: Setting up Coding Intelligence](https://developer.apple.com/documentation/xcode/setting-up-coding-intelligence)
- [Apple Developer: Writing code with intelligence in Xcode](https://developer.apple.com/documentation/xcode/writing-code-with-intelligence-in-xcode) — opening the assistant and choosing the model
- [LM Studio: local server](https://lmstudio.ai/docs/developer/core/server)
- [LM Studio: OpenAI-compatible API](https://lmstudio.ai/docs/developer/openai-compat)
