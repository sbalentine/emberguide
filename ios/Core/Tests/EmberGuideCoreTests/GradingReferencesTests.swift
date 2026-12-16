import XCTest
@testable import EmberGuideCore
final class GradingReferencesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GradingReferences.valid(categories:["exam-A"],assignments:["canvas-7":"exam-A"]),true)
        XCTAssertEqual(GradingReferences.valid(categories:["a"],assignments:["custom-":"a"]),false)
        XCTAssertEqual(GradingReferences.valid(categories:["b"],assignments:["canvas-1":"x"]),false)
        XCTAssertEqual(GradingReferences.valid(categories:["a_b"],assignments:[:]),false)
    }
    func testEdgeCase() {
    XCTAssertEqual(GradingReferences.valid(categories: [], assignments: [:]), true)
    XCTAssertEqual(GradingReferences.valid(categories: ["a"], assignments: ["canvas-1": "b"]), false)
    XCTAssertEqual(GradingReferences.valid(categories: ["a", "b"], assignments: ["custom-2\n": "b"]), false)
    XCTAssertEqual(GradingReferences.valid(categories: ["a"], assignments: ["canvas-": "a"]), false)
}
}
