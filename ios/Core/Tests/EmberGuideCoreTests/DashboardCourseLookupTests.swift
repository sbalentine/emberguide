import XCTest
@testable import EmberGuideCore
final class DashboardCourseLookupTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DashboardCourseLookup.names(rows:[(1,"X"),(1,"Y")]),["1":"Y"])
        XCTAssertEqual(DashboardCourseLookup.names(rows:[]),[:])
    }
    func testEdgeCase() {
        let rows = [(7, "Alpha"), (7, "Beta"), (9, "Gamma")]
        let result = DashboardCourseLookup.names(rows: rows)
        XCTAssertEqual(result["7"], "Beta")
        XCTAssertEqual(result.count, 2)
        XCTAssertNil(result["8"])
    }
}
