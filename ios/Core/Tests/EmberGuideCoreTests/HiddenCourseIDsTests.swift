import XCTest
@testable import EmberGuideCore
final class HiddenCourseIDsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(HiddenCourseIDs.sortedIDs(["2","11","2","manual-x"]),["11","2","manual-x"])
        XCTAssertEqual(HiddenCourseIDs.sortedIDs([]),[])
    }
    func testEdgeCase() {
        XCTAssertEqual(
            HiddenCourseIDs.sortedIDs(["b", "a", "b", "a", "c"]),
            ["a", "b", "c"]
        )
        XCTAssertEqual(
            HiddenCourseIDs.sortedIDs(["10", "9", "100", "9"]),
            ["10", "100", "9"]
        )
        XCTAssertEqual(HiddenCourseIDs.sortedIDs([""]), [""])
    }
}
