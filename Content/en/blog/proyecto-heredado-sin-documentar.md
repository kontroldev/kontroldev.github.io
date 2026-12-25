---
title: I reopened a team project two years later, and nobody had documented it
subtitle: What I found when I picked up a community Dragon Ball app in SwiftUI, which problems I solved, and what I still can't vouch for.
date: 2026-10-12
author: Raúl Gallego
tags: Swift, SwiftUI, Refactorización
image: https://kontroldev.github.io/proyecto-heredado-sin-documentar-blog-card.png
alt: A MacBook Pro with Xcode showing Swift code from a Dragon Ball app being refactored, next to an iPhone with the character list and a four-star dragon ball
---

# I reopened a team project two years later, and nobody had documented it

Two years ago, I took part in a community Dragon Ball project, an iOS app built with SwiftUI. Now I've picked it back up on my own branch to refactor it, and I ran into what happens to almost everyone who inherits code: no documentation, no memory of anything, and things that were broken. Here's what problems came up, how I solved them, and what I still can't vouch for.

<nav class="article-toc" aria-label="Note contents">
<p class="article-toc-title">In this note</p>
<ol>
<li><a href="#how-it-all-started">How it all started</a></li>
<li><a href="#first-blow-firebase-blocks-the-app">First blow: Firebase fails and the entire app gets stuck</a></li>
<li><a href="#second-blow-problems-the-compiler-doesnt-warn-you-about">Second blow: problems the compiler doesn't warn you about</a></li>
<li><a href="#third-blow-apis-disappear">Third blow: APIs disappear</a></li>
<li><a href="#the-big-decision-my-own-backend">The big decision: building my own backend</a></li>
<li><a href="#how-i-worked-with-ai">How I worked with AI</a></li>
<li><a href="#whats-verified-and-whats-not">What's verified and what's not</a></li>
<li><a href="#what-i-take-away">What I take away</a></li>
</ol>
</nav>

<h2 id="how-it-all-started">How it all started</h2>

Many of us in the MoureDev community don't have formal training. That's why one day we decided to build this project: to work like a real team, split up tasks, coordinate, and touch code we hadn't written ourselves. Exactly what no tutorial teaches you.

It went well, but I always felt it could have been done better. So two years later, I opened a separate branch in Git, intending to fix what was wrong and apply everything I've learned since then.

And it was exactly like a real job: an inherited, undocumented project that hadn't been opened in years. I was lucky here. Since I understand Swift, I could read the code, understand what each piece did, and see where I could contribute. Without that, it would have been much harder.

<h2 id="first-blow-firebase-blocks-the-app">First blow: Firebase fails and the entire app gets stuck</h2>

The Google/Firebase login started failing, and it was tied to app launch. The result: if the login didn't respond, nobody could see the wiki or play. On top of that, when I upgraded to Swift 6, the compiler started complaining about code that had compiled without any problems until then.

I decoupled Firebase from launch and upgraded the project to Swift 6. I came away with a lesson that's now very clear to me: a dependency you don't control can't be in your app's critical path.

<h2 id="second-blow-problems-the-compiler-doesnt-warn-you-about">Second blow: problems the compiler doesn't warn you about</h2>

As I read the code, I kept finding things that didn't cause errors but weren't right:

- Duplicate services doing the same thing.
- Network errors that only showed up in the console, so users saw nothing.
- Force unwraps with `!` everywhere, with a risk of the app crashing.
- Image processing on the main thread.

I fixed it by creating a reusable network client, injecting dependencies so I could test offline, moving image processing off the main thread, and adding an adapter between the API model and the view model.

That adapter paid off the most. A few days later, the API changed and the interface barely noticed.

<h2 id="third-blow-apis-disappear">Third blow: APIs disappear</h2>

On September 19, the two endpoints the app used stopped responding. The wiki and favorites went down. The new API didn't have routes by saga, so I replaced the categories with local filters. Along the way, I fixed a search bug (a search with no results showed the entire catalog) and added loading and error states with a retry button.

There's one detail I'm especially happy about: the new list doesn't include planet or transformations, so that data is fetched when you open a character's detail page. I didn't use other data as a substitute or make anything up. I'd rather show missing data than false data.

<h2 id="the-big-decision-my-own-backend">The big decision: building my own backend</h2>

After three breakages caused by third parties, I decided to stop depending on Firebase and started building my own server with Vapor, PostgreSQL, and JWTKit, without paying anything. The part I enjoyed most was the security:

- The server validates the Google login and creates its own seven-day session, storing only its hash.
- The user always comes from the verified session, never from data sent by the client.
- In the app, the session lives in the Keychain, and one account's favorites can never get mixed up with another's.

As a bonus, I went ahead and built an online card game for four players. Here, the server is in charge: it validates every move, and each player only receives their own hand, so cheating is impossible. To keep two simultaneous moves from overwriting each other, I use row locking in the database along with a version number.

<!-- TODO: app screenshot and simple diagram (app → server → database) -->

<h2 id="how-i-worked-with-ai">How I worked with AI</h2>

I'll be clear: I used AI throughout the whole process, but not to ask it to "build me the backend" and copy whatever came out. When I reached a fork in the road and didn't know which way to go, I asked it to explain the options with their pros and cons. And then I made the choice.

When an explanation didn't add up for me, or sounded convincing but I didn't fully understand it, I pulled out my wild card: the official documentation. That's how I learned something important: an answer that sounds confident isn't necessarily the right one.

<h2 id="whats-verified-and-whats-not">What's verified and what's not</h2>

This is the part that matters most to me.

**Verified:** 23 regression tests with Swift 6, a build of the 75 source files in the main target, and backend tests with 100 complete games that always keep all 108 cards.

**Still pending:** the full build in Xcode, testing on a real device (including the Google login), deployment, and locking on PostgreSQL, because my tests used SQLite, which doesn't validate it.

I'm not going to tell you something works if I haven't seen it work.

<h2 id="what-i-take-away">What I take away</h2>

- Document your code. It would have taken me much less time if someone had done it two years ago, and now it's my turn to leave it better for the next person.
- External services don't belong in the critical path.
- An adapter between the API and the interface absorbs changes.
- Injecting dependencies is what lets you test without a network.
- AI speeds things up, but the decision and the responsibility are yours.
- Being upfront about what you haven't tested builds more trust than showing off.

Right now, [your goal: I'm looking for my first role as an iOS developer, etc.]. If your team needs someone who can read other people's code, fix what breaks, and double-check what they're told, I'd love to talk with you. The code is on [GitHub](https://github.com/kontroldev/Proyecto-Dragon-ball-Swift), and you can find me on [LinkedIn](https://www.linkedin.com/in/raulgallegoalonso/).
