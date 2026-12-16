import XCTest
@testable import EmberGuideCore
final class ParityBadgeDatesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(BadgeDates.valid(["a":"2024-04-31"]), false) }
    func testBoundary1() { XCTAssertEqual(BadgeDates.valid([:]), true) }
}
