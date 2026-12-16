import XCTest
@testable import EmberGuideCore
final class GradingFormSelectionsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GradingFormSelections.apply(existing:["x":"a","y":"b"],categories:["a"],updates:["x":"","z":"a"]),["z":"a"])
        XCTAssertNil(GradingFormSelections.apply(existing:[:],categories:[],updates:["x":"b"]))
    }
    func testEdgeCase() {
    XCTAssertEqual(GradingFormSelections.apply(existing: ["x": "a", "y": "b"], categories: ["a", "b"], updates: ["x": ""]), ["y": "b"])
}
}
