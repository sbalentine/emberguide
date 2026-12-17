import XCTest
@testable import EmberGuideCore

final class ClosureEntriesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ClosureEntries.parse("2026-02-01 | Break\n2026-02-03, 2026-02-04"),["2026-02-01":"Break","2026-02-03":"","2026-02-04":""])
        XCTAssertNil(ClosureEntries.parse("2026-01-01 | A\n2026-01-01 | B"))
    }

    func testEdgeCase() {
        XCTAssertNil(ClosureEntries.parse("2026-02-01 | A\r\n2026-02-01"))
    }
}
