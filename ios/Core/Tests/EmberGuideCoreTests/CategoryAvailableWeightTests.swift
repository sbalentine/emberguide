import XCTest
@testable import EmberGuideCore
final class CategoryAvailableWeightTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CategoryAvailableWeight.available(weights:["a":50,"b":30],editing:"a"),70)
        XCTAssertEqual(CategoryAvailableWeight.available(weights:[:],editing:"a"),100)
    }
    func testEdgeCase() {
    XCTAssertEqual(CategoryAvailableWeight.available(weights: ["a": 60, "b": 25, "c": 15], editing: "b"), 25)
    XCTAssertEqual(CategoryAvailableWeight.available(weights: ["a": 10, "b": 120], editing: "a"), 0)
    XCTAssertEqual(CategoryAvailableWeight.available(weights: ["x": 40], editing: "y"), 60)
}
}
