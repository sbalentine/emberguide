import XCTest
@testable import EmberGuideCore
final class ParitySparkNearestWeekTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkNearestWeek.day(candidates:[7, 13], today:10), 7) }
    func testBoundary1() { XCTAssertEqual(SparkNearestWeek.day(candidates:[-2, 4, 8], today:5), 4) }
}
