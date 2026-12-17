import XCTest
@testable import EmberGuideCore
final class CanvasHiddenCollectionsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CanvasHiddenCollections.filter(data:["grades":["a","b"],"notes":["a"]],hidden:["a"]),["grades":["b"],"notes":["a"],"missing":[],"upcoming":[]])
        XCTAssertEqual(CanvasHiddenCollections.filter(data:[:],hidden:[]),["grades":[],"missing":[],"upcoming":[]])
    }
    func testEdgeCase() {
    let result = CanvasHiddenCollections.filter(data: ["grades": ["a", "b", "c"], "notes": ["b"]], hidden: ["b", "z"])
    XCTAssertEqual(result["grades"], ["a", "c"])
    XCTAssertEqual(result["notes"], ["b"])
    XCTAssertEqual(result.count, 4)
}
}
