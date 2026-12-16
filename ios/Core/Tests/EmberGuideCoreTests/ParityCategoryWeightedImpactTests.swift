import XCTest
@testable import EmberGuideCore
final class ParityCategoryWeightedImpactTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CategoryWeightedImpact.delta(old:0, new:1, weight:33, active:7), 4.7) }
    func testBoundary1() { XCTAssertNil(CategoryWeightedImpact.delta(old:50, new:75, weight:40, active:0)) }
}
