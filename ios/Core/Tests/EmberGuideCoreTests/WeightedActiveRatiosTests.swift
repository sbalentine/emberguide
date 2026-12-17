import XCTest
@testable import EmberGuideCore
final class WeightedActiveRatiosTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(WeightedActiveRatios.ratios(totals:["a":[2,4],"b":[1,0]],weights:["a":60,"b":40]),["a":0.5])
        XCTAssertEqual(WeightedActiveRatios.ratios(totals:["x":[3,5]],weights:[:]),[:])
    }
    func testEdgeCase() {
        let totals = ["a": [3.0, 6.0], "b": [5.0, 0.0], "c": [2.0]]
        let weights = ["a": 30.0, "b": 70.0, "c": 10.0]
        XCTAssertEqual(WeightedActiveRatios.ratios(totals: totals, weights: weights), ["a": 0.5])
    }
}
