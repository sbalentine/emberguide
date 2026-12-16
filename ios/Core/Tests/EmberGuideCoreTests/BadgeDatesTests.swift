import XCTest
@testable import EmberGuideCore

final class BadgeDatesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(BadgeDates.valid(["a":"2024-02-29"]),true)
        XCTAssertEqual(BadgeDates.valid(["a":"2025-02-29"]),false)
        XCTAssertEqual(BadgeDates.valid(["x":"2026-1-03"]),false)
    }

    func testEdgeCase() {
        XCTAssertFalse(BadgeDates.valid(["a":"1900-02-29"]))
    }
}
