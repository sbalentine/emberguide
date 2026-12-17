import XCTest
@testable import EmberGuideCore
final class ParitySparkWeekWindowTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkWeekWindow.indices(seconds:[]), []) }
    func testBoundary1() { XCTAssertEqual(SparkWeekWindow.indices(seconds:[nil, 604800, 0, -1, 604801]), [2,1]) }
}
