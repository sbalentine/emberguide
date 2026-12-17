import XCTest
@testable import EmberGuideCore
final class ParityWeightedActiveRatiosTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(WeightedActiveRatios.ratios(totals:["a":[1,4],"b":[3,4]], weights:["a":40,"b":60]), ["a":0.25,"b":0.75]) }
    func testBoundary1() { XCTAssertEqual(WeightedActiveRatios.ratios(totals:["a":[3,6],"b":[2,4]], weights:["a":0,"b":100]), ["b":0.5]) }
}
