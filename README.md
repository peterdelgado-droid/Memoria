# Memoria • Leer juntos 0.1
Local prototype for Xcode 16 or newer. macOS 14+ and iPadOS 17+. No dependencies, accounts or AI required.

1. Unzip and open Memoria.xcodeproj directly. Package.swift is only for the logic tests.
2. Select Memoria → My Mac and press ⌘R. If signing is requested, choose Sign to Run Locally for Mac or set your team and a unique bundle identifier under Signing & Capabilities.
3. Click the second passage on the left. Both panels should highlight and underline it. Click again to clear. Select another sentence and press Siguiente on the right. Both sides should move to page two with no highlight.
4. Use A+ on one side. The other side should retain its size. Scroll if needed. Read through page three and press Releer to return to page one.
5. Run on an iPad simulator to check the standalone reader. Rotate and try large accessibility text. For a physical device select your team and change com.example.MemoriaReader to your unique identifier.

From Terminal in this folder run the pure Swift state tests with `swift test`. For a separate local build check use `xcodebuild -project Memoria.xcodeproj -scheme Memoria -destination 'platform=macOS' build`.

The two Mac panels share a single in-memory StoryState. Closing the window resets progress. The iPad runs independently. No SharePlay, video, speech tracking, games or model generation yet. The four images in docs illustrate the longer-term design. The app uses one original illustration across all three pages. Swift syntax and project references were checked on Linux. Build, tests and visual verification require your Apple environment.

Next milestone: replace shared bindings between roles with commands and snapshots over a test transport, then exercise GroupActivities on two signed devices.
