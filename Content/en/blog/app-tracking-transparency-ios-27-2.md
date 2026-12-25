---
title: App Tracking Transparency in iOS 27.2: what changes in Europe and how to implement it in Swift
subtitle: Apple introduces a new privacy prompt, Markdown support, and the ability to ask for authorization again after one year.
date: 2026-11-01
author: Raúl Gallego
tags: iOS 27, Swift, SwiftUI, Privacidad, Apple
image: https://kontroldev.github.io/app-tracking-transparency-ios-27-2-blog-card.png
alt: “App Tracking Transparency en iOS 27.2” cover image with an iPhone showing the new tracking prompt with the Additional Information, Allow Tracking, and Don't Allow buttons, surrounded by icons for EU changes, Markdown text, the additional information button, and the new yearly request
---

# App Tracking Transparency in iOS 27.2: what changes in Europe and how to implement it in Swift

Privacy remains one of the cornerstones of the Apple ecosystem. Since App Tracking Transparency (ATT) arrived in 2021, developers have had to ask for authorization before carrying out certain user tracking activities.

With **iOS 27.2 and iPadOS 27.2**, available since October 26, 2026, Apple introduces important changes to this system for users in the European Union.

The new features include an alternative interface for requesting authorization, explanations formatted with Markdown, an optional additional information button, and the ability to repeat the request after one year.

These changes don't just affect how the prompt is presented. They also require us to review how we handle authorization in our apps.

In this article, we'll look at what's changing, how to use the new API in Swift, and what's worth checking before releasing an update.

<nav class="article-toc" aria-label="Note contents">
<p class="article-toc-title">In this note</p>
<ol>
<li><a href="#what-is-att">What is App Tracking Transparency?</a></li>
<li><a href="#what-changes">What changes with iOS 27.2?</a></li>
<li><a href="#what-doesnt-change">What doesn't change: permission is still required</a></li>
<li><a href="#new-api">The new App Tracking Transparency API in Swift</a></li>
<li><a href="#authorization-statuses">Understanding the authorization statuses</a></li>
<li><a href="#markdown-info-plist">New Markdown support in Info.plist</a></li>
<li><a href="#additional-information">The “Additional Information” button</a></li>
<li><a href="#yearly-request">Asking for authorization again after one year</a></li>
<li><a href="#how-to-test">How to test the changes in an iOS app</a></li>
<li><a href="#checklist">Checklist before releasing an update</a></li>
<li><a href="#faq">Frequently asked questions</a></li>
<li><a href="#conclusion">My conclusion as an iOS developer</a></li>
</ol>
</nav>

<h2 id="what-is-att">What is App Tracking Transparency?</h2>

App Tracking Transparency is the framework that lets an app ask for authorization to track a user across apps and websites owned by other companies.

For example, if an app wants to combine information about a person's activity with data from other companies to show personalized ads or measure campaigns, it may need that person's authorization through ATT.

To manage this permission, Apple provides the `ATTrackingManager` class, included in the `AppTrackingTransparency` framework.

It's worth remembering two important points:

- Tracking can happen through third-party SDKs, even if our app doesn't show ads directly.
- Using alternative identifiers, such as hashed email addresses, doesn't let you get around ATT's requirements.

**Important:** not every app needs to show this prompt. It's only necessary when the app carries out activities that fall within Apple's definition of tracking.

<h2 id="what-changes">What changes with iOS 27.2?</h2>

Apple announced these changes on September 16, 2026, as part of its agreements with certain European competition authorities.

The main new feature is an alternative version of the App Tracking Transparency prompt, designed specifically for the European Union.

Its availability depends on the country where the app is distributed:

| Country or region | Available interface |
|---|---|
| Germany | New interface required |
| France | New interface required |
| Italy | New interface required |
| Poland | New interface required |
| Romania | New interface required |
| Rest of the EU, including Spain | New interface optional |
| Outside the EU | Traditional interface |

The system takes care of applying the corresponding regional behavior. We shouldn't try to replace that logic by checking only `Locale.current`.

### What's new in the prompt?

The alternative interface includes:

- An expanded presentation with changes to the format and wording.
- More room to explain what data will be used and for what purpose.
- Support for an additional description written in Markdown.
- An optional button called “Additional Information.”

The intent is for people to better understand what they're authorizing before making a decision.

<h2 id="what-doesnt-change">What doesn't change: permission is still required</h2>

Although the new prompt adds more options, Apple keeps the existing requirements for requesting authorization.

This means an app can't start tracking just because it has shown a more detailed explanation.

The obligation to respect the user's decisions doesn't change either.

In practice, we still need to check the authorization status before turning on any feature that involves tracking.

<h2 id="new-api">The new App Tracking Transparency API in Swift</h2>

Until now, the usual way to ask for permission was to use `requestTrackingAuthorization`.

With iOS 27.2, Apple adds a variant that lets you request the expanded interface and include an action to show additional information.

The documented signature is:

```swift
ATTrackingManager.requestTrackingAuthorization(
    preferExpandedInterface: Bool,
    additionalInformationAction: (() -> Void)?,
    completionHandler: @escaping (ATTrackingManager.AuthorizationStatus) -> Void
)
```

The `preferExpandedInterface` parameter indicates that we prefer to use the new interface where it's available.

Meanwhile, `additionalInformationAction` lets you run an action when the user asks for more information.

### Practical example

We can wrap the call in a simple function:

```swift
import AppTrackingTransparency

func requestTrackingPermission(
    showInformation: @escaping () -> Void,
    completion: @escaping (ATTrackingManager.AuthorizationStatus) -> Void
) {
    if #available(iOS 27.2, *) {
        ATTrackingManager.requestTrackingAuthorization(
            preferExpandedInterface: true,
            additionalInformationAction: showInformation,
            completionHandler: completion
        )
    } else {
        ATTrackingManager.requestTrackingAuthorization(
            completionHandler: completion
        )
    }
}
```

With this approach, we stay compatible with earlier versions of iOS and use the new API when it's available.

The final decision about which interface to show belongs to the system.

**Technical note:** during the iOS 27.2 betas, different names appeared for this API's parameters. The example uses `preferExpandedInterface`, which is the name currently published in Apple's documentation. Before shipping it to production, it's a good idea to check the signature against the SDK installed in Xcode.

<h2 id="authorization-statuses">Understanding the authorization statuses</h2>

The `ATTrackingManager` class provides four possible authorization statuses.

| Status | Meaning | What the app should do |
|---|---|---|
| `.authorized` | The user has authorized tracking | Can turn on the permitted tracking |
| `.denied` | The user has denied authorization | Must not track |
| `.restricted` | The system restricts authorization | Must not track |
| `.notDetermined` | No decision has been recorded | Should wait or ask for authorization when appropriate |

Here's a simple example of handling the result:

```swift
func handleAuthorization(
    _ status: ATTrackingManager.AuthorizationStatus
) {
    switch status {
    case .authorized:
        print("Tracking authorized")

    case .denied:
        print("Tracking denied")

    case .restricted:
        print("Tracking restricted")

    case .notDetermined:
        print("The user hasn't decided yet")

    @unknown default:
        break
    }
}
```

This code shows how to interpret the statuses. In a real app, we should connect each case to the corresponding services and make sure no SDK tracks anything before the necessary authorization is in place.

<h2 id="markdown-info-plist">New Markdown support in Info.plist</h2>

Another interesting new feature is the addition of the key:

`NSUserTrackingMarkdownUsageDescription`

This property lets you use formatted text in the description of the new prompt.

For example:

```markdown
With your permission, we'll use certain data to:

- Show you **more relevant ads**.
- Measure how effective our ad campaigns are.
- Understand how our ads perform in other apps and on other websites.
```

It's important for these explanations to reflect exactly how the app and its providers process data.

The new key doesn't replace `NSUserTrackingUsageDescription`, which is still required when using the ATT API.

So we need to keep the traditional description and add the Markdown version when we decide to use this feature.

It's also a good idea to localize both texts into the languages your app supports.

<h2 id="additional-information">The “Additional Information” button</h2>

One of the most interesting new features in iOS 27.2 is the ability to offer supplementary information from the system prompt itself.

If we provide an action through `additionalInformationAction`, the system can show the “Additional Information” button.

When the user taps this button:

1. The prompt closes.
2. No authorization decision is recorded.
3. The action provided by our app runs.
4. The result of the request is `.notDetermined`.

That last point is especially important.

**`.notDetermined` doesn't mean the user has denied tracking.** It simply indicates they haven't made a decision yet.

We can use this action to present a SwiftUI screen with more detailed information about how data is processed.

For example, a view could explain what information is collected, who it's shared with, and what it's used for.

After showing it, we can return to the authorization flow when appropriate.

However, we must respect the preferences expressed on that screen. Apple states that we shouldn't send someone who has rejected all the relevant purposes back to the ATT prompt.

It's also not allowed to make access to an app's features conditional on the user accepting tracking, or to offer incentives to get their authorization.

<h2 id="yearly-request">Asking for authorization again after one year</h2>

Until now, one of ATT's best-known characteristics was that the prompt was usually shown only once per app.

With iOS 27.2, Apple introduces an exception for users in the European Union.

It's now possible to ask for authorization again **one year after the previous response**, regardless of whether the user allowed or denied tracking.

This doesn't mean authorization automatically expires after a year.

It's a new opportunity to present the request, not a mandatory reset of preferences.

There's also an important limitation: if the user has turned off the setting that allows apps to request authorization, we won't be able to show the prompt again.

### What does it mean for our code?

Many apps use a check similar to this one:

```swift
guard ATTrackingManager.trackingAuthorizationStatus
    == .notDetermined else {
    return
}
```

This condition still makes sense when we want to avoid unnecessary requests.

However, if our app needs to take advantage of the new option to repeat the request each year, we'll need to review the logic that decides when to present it.

It's best to distinguish between the first request and a later request that may be allowed.

We shouldn't show prompts constantly or assume the system will present the dialog every time we call the API.

Authorization should be requested within a reasonable flow that respects the user.

<h2 id="how-to-test">How to test the changes in an iOS app</h2>

Before implementing these changes in a published app, it's a good idea to prepare several test scenarios.

### 1. First install

Check how the prompt appears when the user hasn't made any decision yet.

### 2. Authorization allowed or denied

Verify that SDKs and tracking services correctly respect the status returned by the system.

### 3. Additional information button

Check that the expected information is shown and that `.notDetermined` isn't mistakenly interpreted as a denial.

### 4. Changes from Settings

Verify how the app responds when the user changes their authorization outside the app.

### 5. Compatibility with earlier versions

Make sure the app still uses the traditional prompt correctly on systems earlier than iOS 27.2.

### 6. Regional behavior

Review the expected differences between countries where the new interface is required and those where it's optional.

These checks are especially important if our app uses advertising or attribution SDKs.

How the permission is presented and how the app actually behaves must be consistent.

<h2 id="checklist">Checklist before releasing an update</h2>

If your app uses App Tracking Transparency, these are the things I'd review before submitting a new version to App Store Connect:

- Check whether the app really needs to request ATT.
- Review third-party SDKs and their data collection practices.
- Keep `NSUserTrackingUsageDescription` correctly configured.
- Consider adopting `NSUserTrackingMarkdownUsageDescription`.
- Update the API call if you want to use the expanded interface.
- Handle every authorization status correctly.
- Don't interpret the “Additional Information” button as a denial.
- Review the logic related to the new yearly requests.
- Check the behavior on earlier versions of iOS.
- Verify that no service tracks without authorization.

<h2 id="faq">Frequently asked questions</h2>

### Is the new interface required in Spain?

No. In Spain, the new App Tracking Transparency interface is optional. In Germany, France, Italy, Poland, and Romania, it's the only version available.

### Do all apps need to implement these changes?

No. If your app doesn't carry out tracking activities that require ATT, it doesn't need to request this permission just because it runs on iOS 27.2.

### Do I need to check the user's country manually?

Not to choose the regional variant of the prompt. The system applies the corresponding rules. Checking only the configured language or region doesn't reliably tell you which interface should be presented.

### Does authorization expire after a year?

No. Apple lets you ask for authorization again after that period in the European Union, but that doesn't mean the previous consent automatically expires within ATT.

### Can I replace Apple's prompt with my own screen?

No. A custom explanation can complement the process, but it doesn't replace the system authorization when ATT is required.

<h2 id="conclusion">My conclusion as an iOS developer</h2>

The App Tracking Transparency changes in iOS 27.2 are a good example of how a seemingly small update can affect different parts of an app.

It's not just about changing an API call. We also need to understand how the system works, review the authorization logic, and make sure the services we use respect people's decisions.

Personally, I find it interesting that Apple lets us offer more detailed explanations before asking for authorization.

I believe a good user experience isn't only about designing attractive interfaces. It also means clearly communicating what our app does and why it needs certain permissions.

As an iOS developer, I think it's important to follow changes like these, understand them, and learn to integrate them responsibly.

I haven't implemented or tested this new flow in an app of my own yet, so the examples in this article should be understood as a reference based on Apple's documentation, not as code validated in production.

**Privacy shouldn't be a feature added at the end of development, but a fundamental part of the design of any app.**

---

### About the author

I'm Raúl Gallego, a junior iOS developer in Barcelona.

I work with Swift, SwiftUI, SwiftData, and Swift Testing, and on this blog I share what I learn while building apps for the Apple ecosystem.

You can check out my projects on the [home page](/en/), read other articles on the [blog](/en/blog/), or connect with me on [LinkedIn](https://www.linkedin.com/in/raulgallegoalonso/).

### Sources and documentation

- [Apple Developer: Updates to App Tracking Transparency in the European Union](https://developer.apple.com/news/?id=idsft9ai)
- [Apple Developer: User Privacy and Data Use](https://developer.apple.com/app-store/user-privacy-and-data-use/)
- [Apple Developer: App Tracking Transparency](https://developer.apple.com/documentation/apptrackingtransparency)
- [Apple Developer: iOS & iPadOS 27.2 Release Notes](https://developer.apple.com/documentation/ios-ipados-release-notes/ios-ipados-27_2-release-notes)
- [Apple Developer: NSUserTrackingMarkdownUsageDescription](https://developer.apple.com/documentation/bundleresources/information-property-list/nsusertrackingmarkdownusagedescription)
- [Apple Developer: NSUserTrackingUsageDescription](https://developer.apple.com/documentation/bundleresources/information-property-list/nsusertrackingusagedescription)
