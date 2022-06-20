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
}
