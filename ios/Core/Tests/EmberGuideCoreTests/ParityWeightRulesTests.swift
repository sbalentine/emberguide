import XCTest
@testable import EmberGuideCore
final class ParityWeightRulesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(WeightRules.valid([("Final", 100.0)], weighted: false), true) }
    func testBoundary1() { XCTAssertEqual(WeightRules.valid([("A", 60.0), ("B", 40.000002)], weighted: false), false) }
}
