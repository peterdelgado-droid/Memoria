struct StoryState: Equatable, Codable, Sendable {
    static let pages = [
        ["Ana abrió la ventana.", "Un canario amarillo cantaba entre los geranios.", "Ana silbó y el canario le contestó."],
        ["A la mañana siguiente, Ana oyó el mismo silbido.", "Miró entre las flores. El canario no estaba.", "Al otro lado de la calle, alguien se reía."],
        ["Era su vecina Rosa, que también sabía silbar.", "Desde aquel día, las dos se saludaban con la misma melodía.", "A veces, el canario se unía al dúo."]
    ]
    private(set) var page = 0
    private(set) var mark: Int?
    private(set) var revision = 0
    var lines: [String] { Self.pages[page] }
    var last: Bool { page == Self.pages.count - 1 }

    mutating func move(to index: Int) {
        guard Self.pages.indices.contains(index), index != page else { return }
        page = index
        mark = nil
        revision += 1
    }

    mutating func point(at index: Int, expected: Int) {
        guard revision == expected, lines.indices.contains(index) else { return }
        mark = mark == index ? nil : index
        revision += 1
    }
}
