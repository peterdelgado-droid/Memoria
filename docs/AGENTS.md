# Memoria • Local development guide

## Product
Memoria helps families spend time together through illustrated Spanish stories and games. The first experience is Leer juntos. An older reader reads aloud on an iPad while a companion follows the same passage on a Mac. The reader chooses when to turn pages. The companion may point out a sentence. Keep solo reading available. Design for eventual commercial use without hardcoding family names, personal history or device ownership.

## Start here
Read README.md for the runnable demo, docs/Product.md for user journeys and docs/Architecture.md for proposed architecture. Inspect current source before editing. The docs describe future features as well as today's demo. Keep local changes, signing settings and user work intact. Explain engineering tradeoffs concisely in English. Use Spanish for visible UI and accessibility strings.

## Current baseline • v0.1
- Memoria.xcodeproj has one multiplatform Memoria app target. Swift 6, SwiftUI, macOS 14+ and iPadOS 17+. Package.swift builds the pure logic tests separately.
- App/Reader.swift contains MemoriaApp, ReadingRoom, Reader and PageButton. On Mac two panels share a binding. On iPad the reader is independent. There is no network connection yet.
- App/Story.swift contains StoryState, three pages, page bounds and revision-checked highlights. Tests/StoryTests.swift covers navigation, replay and stale or duplicate hints.
- App/Canario.png is the bundled illustration. The four images in docs/images are design references. The video tiles are illustrative. FaceTime controls its own windows.
- The initial archive passed syntax and project reference checks only. Verify builds locally before treating the baseline as working.

## Design and accessibility
Use docs/images/reading.png for the reading layout. Prefer warm ivory, forest green, watercolor art, rounded scalable type and amber highlights with an underline. Keep the text readable at large sizes. Aim for 60 pt controls, clear Spanish labels, logical VoiceOver order and reduced motion. Leave one primary action per step. Avoid timers, scores, unsolicited corrections and clinical claims. Font size and scrolling are local. A page turn clears the shared highlight. Repeating a deliberate selection removes the highlight.

## Engineering
Keep domain rules deterministic and testable outside SwiftUI. Use value types for messages and isolate UI state on the main actor. Keep session coordination separate from rendering. Maintain explicit Xcode file references and build phases when adding files. Update the Swift package source selection so domain tests stay independent of Apple UI frameworks. Prefer native frameworks. Keep changes scoped to the current milestone.

## Verification from the project root
Run these commands separately and report results, including any skipped checks and why.
```sh
xcodebuild -version
xcodebuild -list -project Memoria.xcodeproj
swift test
xcodebuild -project Memoria.xcodeproj -scheme Memoria -destination 'platform=macOS' build
xcodebuild -project Memoria.xcodeproj -scheme Memoria -destination 'generic/platform=iOS Simulator' build
```
If tools or SDKs are missing, identify the exact dependency. A generic simulator build does not verify an iPad launch. Follow README.md for interaction checks. Test highlights in both panels, page bounds, replay, independent text sizes and readability on a rotating iPad simulator. Check that the illustration loads. Report device-only checks separately.

## Delivery sequence
1. Establish the baseline. Resolve compiler and test failures with minimal changes. Keep the Mac demo runnable.
2. Separate both roles with in-memory commands and snapshots. Make the reader authoritative. Test delayed hints, duplicates, out-of-order snapshots and joining mid-story. Validate decoded page and sentence indices before indexing arrays.
3. Add SharePlay via GroupActivities and GroupSessionMessenger. Keep content IDs stable across devices. Check the invitation, decline, leave and reconnect paths on signed devices with separate accounts. Maintain solo mode and let users leave sharing independently of FaceTime.
4. Add Buscar parejas, then La compra and ¿Qué falta? Reuse the session layer. Keep hints optional.
5. Offer on-device story drafts via Foundation Models on supported Macs. Gate by OS, model and language availability. Allow editing and explicit review before sharing. Always ship bundled stories that work without AI on inexpensive iPads.

Keep calls under system control. Do not record or transcribe conversations. Share only confirmed content. Avoid adding analytics, accounts, subscriptions or a custom video backend to the pilot. Review commercial features separately.
