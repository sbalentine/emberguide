import XCTest
@testable import EmberGuideCore
final class ParityWeightedCategoryBreakdownTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(WeightedCategoryBreakdown.groups(rows:[("z",0,0),("z",0,0)]), ["z":[0.0,0.0]]) }
    func testBoundary1() { XCTAssertEqual(WeightedCategoryBreakdown.groups(rows:[("y",3,2),("y",1,2)]), ["y":[4.0,4.0]]) }
}
