@testable import RecordCrate
import XCTest

final class CrateTests: XCTestCase {
    func testSameTitleDifferentPressings() {
        var crate = Crate(albums: Album.crate)
        crate.toggle(11)
        XCTAssertEqual(crate.picks, [11])
        XCTAssertFalse(crate.picks.contains(14))
        crate.toggle(11)
        XCTAssertTrue(crate.picks.isEmpty)
    }

    func testUnknownRecordIsIgnored() {
        var crate = Crate(albums: Album.crate)
        crate.toggle(99)
        XCTAssertTrue(crate.picks.isEmpty)
    }

    func testSearchByArtist() {
        let crate = Crate(albums: Album.crate)
        XCTAssertEqual(crate.matching(" RIO ").map(\.id), [11])
        XCTAssertEqual(crate.matching("melanie").map(\.id), [13])
    }

    func testSearchKeepsTheOrder() {
        let crate = Crate(albums: Album.crate)
        XCTAssertEqual(crate.matching("light").map(\.id), [11, 14])
        XCTAssertEqual(crate.matching("   ").count, Album.crate.count)
        XCTAssertTrue(crate.matching("jupiter").isEmpty)
    }

    func testClearingSearchBringsPicksBack() {
        var crate = Crate(albums: Album.crate)
        crate.toggle(14)
        XCTAssertNil(crate.shelves(for: "rio")[.picks])
        XCTAssertEqual(crate.shelves(for: "")[.picks], [14])
        XCTAssertEqual(crate.shelves(for: "light")[.rest], [11])
    }

    func testOneShelfWhenEverythingIsPicked() {
        var crate = Crate(albums: Album.crate)
        for album in Album.crate {
            crate.toggle(album.id)
        }
        XCTAssertNil(crate.shelves(for: "")[.rest])
        XCTAssertEqual(crate.shelves(for: "")[.picks], Album.crate.map(\.id))
    }
}
