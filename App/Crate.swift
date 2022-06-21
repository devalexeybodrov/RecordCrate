import Foundation

struct Crate {
    let albums: [Album]
    private(set) var picks: Set<Int> = []

    mutating func toggle(_ id: Int) {
        guard albums.contains(where: { $0.id == id }) else { return }
        if !picks.insert(id).inserted {
            picks.remove(id)
        }
    }
}

extension Crate {
    func matching(_ query: String) -> [Album] {
        let term = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !term.isEmpty else { return albums }
        return albums.filter { album in
            [album.title, album.artist].contains {
                $0.range(of: term, options: [.caseInsensitive, .diacriticInsensitive]) != nil
            }
        }
    }
}

extension Crate {
    func shelves(for query: String) -> [Shelf: [Int]] {
        let visible = matching(query)
        let groups = Dictionary(grouping: visible) { album -> Shelf in
            picks.contains(album.id) ? .picks : .rest
        }
        return groups.mapValues { $0.map(\.id) }
    }
}
