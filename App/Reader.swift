import SwiftUI

@main
struct MemoriaApp: App {
    var body: some Scene {
        WindowGroup {
            ReadingRoom()
                .environment(\.locale, Locale(identifier: "es_ES"))
                .preferredColorScheme(.light)
        }
    }
}

private let ink = Color(red: 0.12, green: 0.29, blue: 0.17)
private let paper = Color(red: 1, green: 0.97, blue: 0.90)

struct ReadingRoom: View {
    @State private var story = StoryState()

    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Label("Memoria", systemImage: "leaf.fill").font(.title.bold())
                Spacer()
                #if os(macOS)
                Text("Leer juntos · Simulación local").font(.headline)
                #else
                Text("Lectura individual").font(.headline)
                #endif
            }
            HStack(spacing: 18) {
                #if os(macOS)
                Reader(story: $story, companion: true)
                #endif
                Reader(story: $story, companion: false)
            }
        }
        .padding(22)
        .foregroundStyle(ink)
        .background(paper.ignoresSafeArea())
        #if os(macOS)
        .frame(minWidth: 920, idealWidth: 1160, minHeight: 560, idealHeight: 790)
        #endif
    }
}

struct Reader: View {
    @Binding var story: StoryState
    let companion: Bool
    @State private var larger = false
    @ScaledMetric(relativeTo: .title) private var size: CGFloat = 28

    var body: some View {
        VStack(spacing: 12) {
            HStack {
                Label(companion ? "Acompañante" : "Lectura", systemImage: companion ? "macbook" : "book")
                Spacer()
                Button(larger ? "A−" : "A+") { larger.toggle() }
                    .accessibilityLabel(larger ? "Reducir letra" : "Ampliar letra")
                    .buttonStyle(.bordered)
                Text("\(story.page + 1) de \(StoryState.pages.count)")
            }.font(.headline)
            ScrollView {
                VStack(spacing: 14) {
                    Image("Canario").resizable().scaledToFit()
                        .frame(maxHeight: 180)
                        .clipShape(RoundedRectangle(cornerRadius: 22))
                        .accessibilityLabel("Un canario amarillo entre geranios rojos")
                    Text("El canario del balcón")
                        .font(.system(.title, design: .rounded, weight: .bold))
                        .multilineTextAlignment(.center)
                    VStack(alignment: .leading, spacing: 6) {
                        ForEach(story.lines.indices, id: \.self) { i in
                            let revision = story.revision
                            if companion {
                                Button { story.point(at: i, expected: revision) } label: {
                                    phrase(i)
                                }.buttonStyle(.plain)
                            } else {
                                phrase(i)
                            }
                        }
                    }
                }.frame(maxWidth: .infinity)
            }.id(story.page)
            if companion {
                Text("Selecciona una frase para señalarla. Vuelve a pulsar para quitar la marca.")
                    .font(.title3).multilineTextAlignment(.center).frame(minHeight: 60)
            } else {
                HStack {
                    Button("Anterior") { story.move(to: story.page - 1) }
                        .disabled(story.page == 0).opacity(story.page == 0 ? 0.45 : 1)
                    Button(story.last ? "Releer" : "Siguiente") {
                        story.move(to: story.last ? 0 : story.page + 1)
                    }
                }.buttonStyle(PageButton())
            }
        }
        .padding(18).frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.white.opacity(0.78), in: RoundedRectangle(cornerRadius: 26))
    }

    private func phrase(_ i: Int) -> some View {
        let active = story.mark == i
        return Text(story.lines[i])
            .font(.system(size: size * (larger ? 1.24 : 1), weight: .medium, design: .rounded))
            .underline(active)
            .multilineTextAlignment(.leading)
            .fixedSize(horizontal: false, vertical: true)
            .padding(8).frame(maxWidth: .infinity, alignment: .leading)
            .background(active ? Color.yellow.opacity(0.42) : Color.clear, in: RoundedRectangle(cornerRadius: 12))
            .contentShape(Rectangle())
            .accessibilityValue(active ? "Frase señalada" : "")
    }
}

struct PageButton: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label.font(.title3.bold()).foregroundStyle(.white)
            .frame(maxWidth: .infinity, minHeight: 60)
            .background(ink.opacity(configuration.isPressed ? 0.7 : 1), in: Capsule())
    }
}
