import XCTest
@testable import EmberGuideCore
final class CategoryParticipationTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CategoryParticipation.inactive(weights:["a":50,"b":0,"c":20],possible:["c":1]),["a"])
        XCTAssertEqual(CategoryParticipation.inactive(weights:[:],possible:[:]),[])
    }
    func testEdgeCase() {
    let result = CategoryParticipation.inactive(
        weights: ["x": 3, "y": -1, "z": 7, "w": 0],
        possible: ["x": 0, "z": 4, "w": 9]
    )
    XCTAssertEqual(result, ["x"])
}
}
