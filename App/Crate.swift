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
