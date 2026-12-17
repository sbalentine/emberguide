import XCTest
@testable import EmberGuideCore
final class IcsDateTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(IcsDate.day("20240229",zone:TimeZone(secondsFromGMT:0)!),"2024-02-29")
        XCTAssertNil(IcsDate.day("20260229",zone:TimeZone(secondsFromGMT:0)!))
        XCTAssertEqual(IcsDate.day("20260101T010000Z",zone:TimeZone(secondsFromGMT:-28800)!),"2025-12-31")
    }
    func testEdgeCase() {
        XCTAssertNil(IcsDate.day("20260601T250000",zone:TimeZone.current))
    }
}
