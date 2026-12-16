import XCTest
@testable import EmberGuideCore
final class ParitySparkWeekMondayTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkWeekMonday.offset(sundayBased:2), 1) }
    func testBoundary1() { XCTAssertEqual(SparkWeekMonday.offset(sundayBased:-1), 5) }
}
