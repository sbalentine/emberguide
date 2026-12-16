import XCTest
@testable import EmberGuideCore
final class CatalogRefreshTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CatalogRefresh.merge(visible:["a","b"],previous:["a":["1"],"b":["2"],"c":[]],success:["a":[]]),["a":[],"b":["2"]])
        XCTAssertEqual(CatalogRefresh.merge(visible:["a"],previous:[:],success:[:]),[:])
    }
    func testEdgeCase() {
    let merged = CatalogRefresh.merge(visible: ["a"], previous: ["a": ["1"], "b": ["2"]], success: ["a": []])
    XCTAssertEqual(merged, ["a": []])
}
}
