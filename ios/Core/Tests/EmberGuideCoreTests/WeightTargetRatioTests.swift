import XCTest
@testable import EmberGuideCore
final class WeightTargetRatioTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(WeightTargetRatio.needed(target:90,others:40,weight:50,total:100),100)
        XCTAssertNil(WeightTargetRatio.needed(target:70,others:50,weight:0,total:100))
    }
    func testEdgeCase() {
        XCTAssertEqual(WeightTargetRatio.needed(target: 80, others: 20, weight: 25, total: 40), 96)
        XCTAssertNil(WeightTargetRatio.needed(target: 80, others: 20, weight: 25, total: 0))
    }
}
