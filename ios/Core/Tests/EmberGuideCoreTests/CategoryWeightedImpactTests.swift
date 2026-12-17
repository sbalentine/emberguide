import XCTest
@testable import EmberGuideCore
final class CategoryWeightedImpactTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CategoryWeightedImpact.delta(old:70,new:80,weight:30,active:60),5)
        XCTAssertEqual(CategoryWeightedImpact.delta(old:90,new:80,weight:25,active:100),-2.5)
        XCTAssertNil(CategoryWeightedImpact.delta(old:0,new:1,weight:0,active:0))
    }
    func testEdgeCase() {
        XCTAssertEqual(CategoryWeightedImpact.delta(old: 60, new: 90, weight: 20, active: 40), 15.0)
        XCTAssertNil(CategoryWeightedImpact.delta(old: 10, new: 20, weight: 5, active: -3))
    }
}
