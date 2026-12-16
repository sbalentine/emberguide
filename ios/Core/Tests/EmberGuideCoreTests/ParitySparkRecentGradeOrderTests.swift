import XCTest
@testable import EmberGuideCore
final class ParitySparkRecentGradeOrderTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkRecentGradeOrder.indices(stamps:[nil,"a",nil], limit:2), [1,2]) }
    func testBoundary1() { XCTAssertEqual(SparkRecentGradeOrder.indices(stamps:["b","a"], limit:5), [0,1]) }
}
