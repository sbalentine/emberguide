import XCTest
@testable import EmberGuideCore
final class ParityGradeCategoryRatiosTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradeCategoryRatios.values(rows:[(-9,3,6),(4,2,-1)]), [-3.0,nil]) }
    func testBoundary1() { XCTAssertEqual(GradeCategoryRatios.values(rows:[(5,2,8),(3,0,4),(1,4,2)]), [2.5,nil,0.25]) }
}
