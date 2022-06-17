import Foundation

struct Album: Identifiable {
    let id: Int
    let title: String
    let artist: String

    static let crate = [
        Album(id: 11, title: "First Light", artist: "Río Norte"),
        Album(id: 12, title: "After Hours", artist: "The Lanterns"),
        Album(id: 13, title: "Soft Focus", artist: "Mélanie West"),
        Album(id: 14, title: "First Light", artist: "Paper Isles"),
        Album(id: 15, title: "Ferry Home", artist: "East Pier"),
        Album(id: 16, title: "In Orbit", artist: "Violet Lines"),
        Album(id: 17, title: "Side Street", artist: "Milo Green")
    ]
}
