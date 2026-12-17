import XCTest
@testable import EmberGuideCore
final class CatalogFailuresTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CatalogFailures.errors(visible:["a","b"],success:["a"]),["b":"Could not refresh assignments."])
        XCTAssertEqual(CatalogFailures.errors(visible:[],success:[]),[:])
    }
    func testEdgeCase() {
    let result = CatalogFailures.errors(visible: ["a"], success: ["a", "b"])
    XCTAssertTrue(result.isEmpty, "Success IDs outside the visible list must be ignored.")
}
}
