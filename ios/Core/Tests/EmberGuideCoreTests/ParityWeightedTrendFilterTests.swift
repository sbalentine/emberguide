import XCTest
@testable import EmberGuideCore
final class ParityWeightedTrendFilterTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(WeightedTrendFilter.indices(categories:["b", "a", "b"], known:["a", "b"]), [0, 1, 2]) }
    func testBoundary1() { XCTAssertEqual(WeightedTrendFilter.indices(categories:["a", nil, "b"], known:["b"]), [2]) }
}
