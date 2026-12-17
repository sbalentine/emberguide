import XCTest
@testable import EmberGuideCore
final class ParitySparkWeekOffsetTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkWeekOffset.shift(monday:21, relative:""), 21) }
    func testBoundary1() { XCTAssertEqual(SparkWeekOffset.shift(monday:-7, relative:"next"), 0) }
}
