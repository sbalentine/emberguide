import XCTest
@testable import EmberGuideCore
final class ParityCategoryCoveragePercentTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CategoryCoveragePercent.percent(graded:[1,2,3,4,5,6], assigned:[1:"a",2:"b",3:"c",4:"d",5:"e"], active:["a"]), 16.7) }
    func testBoundary1() { XCTAssertEqual(CategoryCoveragePercent.percent(graded:[3,3,3], assigned:[3:"a"], active:[]), 0.0) }
}
