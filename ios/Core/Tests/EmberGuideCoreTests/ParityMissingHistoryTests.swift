import XCTest
@testable import EmberGuideCore
final class ParityMissingHistoryTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(MissingHistory.record([0:3, 400:2], day: 400, count: 5), [0:3, 400:5]) }
    func testBoundary1() { XCTAssertEqual(MissingHistory.record([1:7, 2:2], day: 402, count: 0), [2:2, 402:0]) }
}
