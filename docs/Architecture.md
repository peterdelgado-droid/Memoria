# Memoria • Technical architecture
Proposed Swift 6 / SwiftUI design · 0.1

## First engineering decision
Test a real Mac–iPad SharePlay session before investing in AI or artwork. Use a shared Xcode project with macOS companion and iPadOS player targets. Enable Group Activities for both. Verify shared activity identity, app association, signing and invitation handling on the actual pair. Select deployment targets once the iPad is known. Keep model-dependent code availability-gated.

## Ownership
| Component | Responsibility |
|---|---|
| MemoriaCore | Pure Swift value types, Codable messages, story and game reducers, validation. No Apple UI imports. |
| SessionTransport | Async message stream, send and leave. In-memory pair for tests, GroupActivities adapter for calls. |
| SessionCoordinator | Actor that serializes commands, checks role and revision, and handles recovery. |
| Reader and Games | MainActor observable presentation state. Views emit intents. Local typography and layout never change shared IDs. |
| StoryProvider | Bundled Spanish content plus optional Mac Foundation Models generator. |
| LocalStore | Bundled JSON and local preferences first. Add SwiftData for saved drafts and favorites when needed. |

## Shared reader contract
A story has an immutable version, language, ordered passages and stable sentence IDs. A passage is a logical page even if large text wraps. Sync IDs, never pixel positions. Use a bundled illustration key. Text remains usable when the illustration is missing.

- Mac proposes the reviewed story once. iPad validates it and becomes the sole state writer. Restrict pilot to one confirmed companion. Ignore extra participants and keep private drafts local.
- Snapshot carries protocol version, session epoch, activity ID, story version, revision, passage ID and optional highlighted sentence ID. Replace reader fields with board state for games.
- iPad navigation increments revision and clears the highlight. Mac sends a highlight request with request UUID, expected revision, passage and sentence. Accept once only when sender and IDs match current state. Return current snapshot on stale requests.
- Mac applies only newer snapshots for the active epoch. On join or reconnect request the current content and snapshot. Do not apply a snapshot until its story is present. Ignore messages from a previous round. If protocol versions differ, explain in Spanish and offer solo mode.
- Show “Reconectando…” on loss. Keep the last passage readable, disable remote hints and let the iPad continue locally. Resync from iPad on return. On leave, cancel receive tasks, clear temporary shared content and detach listeners.

## Privacy and AI
FaceTime handles media. The pilot neither records nor transcribes calls. Keep the camera under system control. Share only confirmed session content. No account, analytics or cloud database required for this prototype.

On the Mac check model and Spanish language support. Generate structured short passages, validate length, nonempty sentences and supported art keys, then assign IDs locally. Require review before sharing. On unavailability, refusal or timeout offer bundled stories without blocking the call. Do not fabricate family history.

## Build and verification sequence
1. **Local reader** — encode the complete story in Product.md. Unit-test previous/next boundaries, highlight clearing and Codable round trips. Run two views over an in-memory transport with different text sizes.
2. **Device test** — start FaceTime between separate accounts. Join SharePlay, turn all three pages, highlight a sentence and disconnect. Rejoin on page two. Both devices must show the same page and highlight without repeating a tap. Verify decline and leave paths. Measure update delay on home Wi-Fi.
3. **First game** — iPad creates one shuffled deck with stable card IDs. Send visible board snapshots after each move. Test double taps, mismatches, hint clearing and rejoining mid-pair.
4. **Family MVP** — add remaining games, reviewed generation and offline fallbacks. Test with AI disabled and at maximum supported text sizes. Retest on the intended inexpensive iPad before broad release.

## Apple references
- [GroupActivities](https://developer.apple.com/documentation/groupactivities)
- [GroupSessionMessenger](https://developer.apple.com/documentation/groupactivities/groupsessionmessenger)
- [Foundation Models](https://developer.apple.com/documentation/foundationmodels)
