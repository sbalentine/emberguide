import XCTest
@testable import EmberGuideCore
final class ManualClassMergeTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ManualClassMerge.merge(existing:["a":"X"],manual:["a":"Y"]),["a":"X","manual-a":"Y"])
        XCTAssertEqual(ManualClassMerge.merge(existing:[:],manual:[:]),[:])
    }
    func testEdgeCase() {
    let result = ManualClassMerge.merge(existing: ["x": "1"], manual: ["y": "2"])
    XCTAssertEqual(result["manual-y"], "2")
    XCTAssertEqual(result["x"], "1")
    XCTAssertNil(result["manual-x"])
}
}
