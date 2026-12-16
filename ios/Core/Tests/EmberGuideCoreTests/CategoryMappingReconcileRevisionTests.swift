import XCTest
@testable import EmberGuideCore
final class CategoryMappingReconcileRevisionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CategoryMappingReconcileRevision.merge(saved:[1:"a",2:"old"],suggested:[1:"b",2:"b"],valid:["a","b"]),[1:"a",2:"b"])
        XCTAssertEqual(CategoryMappingReconcileRevision.merge(saved:[:],suggested:[1:"x"],valid:[]),[:])
    }
    func testEdgeCase() {
    let merged = CategoryMappingReconcileRevision.merge(
        saved: [1: "a", 2: "b"],
        suggested: [2: "c", 3: "c"],
        valid: ["a", "b", "c"]
    )
    XCTAssertEqual(merged[2], "b")
    XCTAssertEqual(merged[3], "c")
}
}
