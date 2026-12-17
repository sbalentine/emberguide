import XCTest
@testable import EmberGuideCore
final class ReviewCanvasPruningTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ReviewCanvasPruning.remove(grades:["a","b","c"],current:["a"],hidden:["b"]),["c"])
        XCTAssertEqual(ReviewCanvasPruning.remove(grades:[],current:[],hidden:[]),[])
    }
    func testEdgeCase() {
    let result = ReviewCanvasPruning.remove(grades: ["x", "y", "z"], current: ["y"], hidden: ["z"])
    XCTAssertEqual(result, ["x"])
}
}
