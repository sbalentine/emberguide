import XCTest
@testable import EmberGuideCore
final class WeightEditorAssignmentsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(WeightEditorAssignments.merge(existing:["canvas-1":"a","custom-2":"b"],changes:["canvas-3":"a"],ids:["a"]),["canvas-1":"a","canvas-3":"a"])
        XCTAssertEqual(WeightEditorAssignments.merge(existing:["canvas-1":"a"],changes:["canvas-1":""],ids:["a"]),[:])
        XCTAssertNil(WeightEditorAssignments.merge(existing:[:],changes:["canvas-1":"x"],ids:[]))
    }
    func testEdgeCase() {
    let result = WeightEditorAssignments.merge(existing: ["canvas-1": "a", "custom-2": "b"], changes: [:], ids: ["b"])
    XCTAssertEqual(result, ["custom-2": "b"])
    XCTAssertNil(WeightEditorAssignments.merge(existing: ["canvas-1": "a"], changes: ["canvas-2": "z"], ids: ["a"]))
}
}
