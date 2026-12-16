import XCTest
@testable import EmberGuideCore
final class DashboardCatalogOverlayTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DashboardCatalogOverlay.merge(base:["x":"b"],modules:["x":"m"],assignments:["x":"a"]),["x":"a"])
        XCTAssertEqual(DashboardCatalogOverlay.merge(base:[:],modules:["y":"m"],assignments:[:]),["y":"m"])
    }
    func testEdgeCase() {
    let merged = DashboardCatalogOverlay.merge(base: ["a": "1", "b": "2"], modules: ["b": "3"], assignments: ["c": "4"])
    XCTAssertEqual(merged["b"], "3")
    XCTAssertEqual(merged["a"], "1")
    XCTAssertEqual(merged["c"], "4")
    XCTAssertEqual(merged.count, 3)
    let empty = DashboardCatalogOverlay.merge(base: [:], modules: [:], assignments: [:])
    XCTAssertTrue(empty.isEmpty)
    let carried = DashboardCatalogOverlay.merge(base: ["z": "0"], modules: ["z": "1"], assignments: [:])
    XCTAssertEqual(carried, ["z": "1"])
}
}
