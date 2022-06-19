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
}
