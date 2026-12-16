import XCTest
@testable import EmberGuideCore
final class ParityEventDurationTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(EventDuration.lastDay(12, 15), 14) }
    func testBoundary1() { XCTAssertEqual(EventDuration.lastDay(-7, nil), -7) }
}
