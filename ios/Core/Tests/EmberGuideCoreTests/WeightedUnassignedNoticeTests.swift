import XCTest
@testable import EmberGuideCore
final class WeightedUnassignedNoticeTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(WeightedUnassignedNotice.text(categories:["a",nil]),"Provisional grade: 1 uncategorized graded assignment excluded. Assign categories to update.")
        XCTAssertNil(WeightedUnassignedNotice.text(categories:["a"]))
        XCTAssertEqual(WeightedUnassignedNotice.text(categories:[nil,nil]),"Provisional grade: 2 uncategorized graded assignments excluded. Assign categories to update.")
    }
    func testEdgeCase() {
    XCTAssertEqual(WeightedUnassignedNotice.text(categories: []), nil)
    XCTAssertEqual(WeightedUnassignedNotice.text(categories: ["a", nil, "b", nil, nil]),
                   "Provisional grade: 3 uncategorized graded assignments excluded. Assign categories to update.")
}
}
