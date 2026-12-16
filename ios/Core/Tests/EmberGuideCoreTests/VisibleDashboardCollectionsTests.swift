import XCTest
@testable import EmberGuideCore
final class VisibleDashboardCollectionsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(VisibleDashboardCollections.filterRows(groups:["grades":["x","a"],"other":["x"]],hidden:["x"]),["grades":["a"],"other":["x"],"missing":[],"upcoming":[],"todo":[]])
        XCTAssertEqual(VisibleDashboardCollections.filterRows(groups:[:],hidden:[]),[:])
    }
    func testEdgeCase() {
    let result = VisibleDashboardCollections.filterRows(groups: ["grades": ["a", "b"], "other": ["c"]], hidden: ["b"])
    XCTAssertEqual(result["grades"], ["a"])
    XCTAssertEqual(result["other"], ["c"])
    XCTAssertEqual(result["missing"], [])
    XCTAssertEqual(result["upcoming"], [])
}
}
