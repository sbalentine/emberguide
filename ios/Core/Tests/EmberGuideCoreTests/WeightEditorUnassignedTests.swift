import XCTest
@testable import EmberGuideCore
final class WeightEditorUnassignedTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(WeightEditorUnassigned.keys(graded:["canvas-1","custom-2","canvas-3"],mapping:["canvas-1":"a","custom-2":"b"],ids:["a"]),["custom-2","canvas-3"])
        XCTAssertEqual(WeightEditorUnassigned.keys(graded:[],mapping:[:],ids:[]),[])
    }
    func testEdgeCase() {
    XCTAssertEqual(WeightEditorUnassigned.keys(graded: ["canvas-1", "custom-2", "canvas-3"], mapping: ["canvas-1": "a", "custom-2": "b"], ids: ["a"]), ["custom-2", "canvas-3"])
    XCTAssertEqual(WeightEditorUnassigned.keys(graded: [], mapping: [:], ids: []), [])
    XCTAssertEqual(WeightEditorUnassigned.keys(graded: ["stale-1"], mapping: ["stale-1": "gone"], ids: ["a"]), ["stale-1"])
}
}
