import XCTest
@testable import EmberGuideCore
final class ReviewCustomPruningTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ReviewCustomPruning.remove(ids:["custom-a","custom-b","canvas-1"],custom:["b"]),["custom-a"])
        XCTAssertEqual(ReviewCustomPruning.remove(ids:["a"],custom:[]),[])
    }
    func testEdgeCase() {
    XCTAssertEqual(ReviewCustomPruning.remove(ids: ["custom-x", "custom-y"], custom: ["x"]), ["custom-y"])
}
}
