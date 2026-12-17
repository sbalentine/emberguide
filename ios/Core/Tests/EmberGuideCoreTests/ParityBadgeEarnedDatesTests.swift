import XCTest
@testable import EmberGuideCore
final class ParityBadgeEarnedDatesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(BadgeEarnedDates.dates(group:"b", goals:[2], earned:["a-2":"2025-01-01T00:00:00Z","b-2":"2026-05-05T00:00:00Z"]), ["2026-05-05T00:00:00Z"]) }
    func testBoundary1() { XCTAssertEqual(BadgeEarnedDates.dates(group:"z", goals:[], earned:["z-1":"2026-01-01T00:00:00Z"]), []) }
}
