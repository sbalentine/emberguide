import XCTest
@testable import EmberGuideCore
final class GradingFormWeightsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GradingFormWeights.weights(rows:[("a"," Test "," 40 "),("b"," ","")]),["a":40])
        XCTAssertNil(GradingFormWeights.weights(rows:[("a","Quiz","oops")]))
    }
    func testEdgeCase() {
    let result = GradingFormWeights.weights(rows: [("x", "Extra", "7.25"), ("y", "", "3")])
    XCTAssertEqual(result, ["x": 7.25, "y": 3.0])
    XCTAssertNil(GradingFormWeights.weights(rows: [("z", "Bad", "1,5")]))
}
}
