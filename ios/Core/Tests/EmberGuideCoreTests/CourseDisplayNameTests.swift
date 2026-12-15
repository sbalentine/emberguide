import XCTest
@testable import EmberGuideCore
final class CourseDisplayNameTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CourseDisplayName.name(nil,[:]),"Unknown Course")
        XCTAssertEqual(CourseDisplayName.name("15",[:]),"Course 15")
        XCTAssertEqual(CourseDisplayName.name("2",["2":"Math"]),"Math")
    }
    func testEdgeCase() {
        let catalog = ["12": "Biology"]
        XCTAssertEqual(CourseDisplayName.name("12", catalog), "Biology")
        XCTAssertEqual(CourseDisplayName.name("13", catalog), "Course 13")
        XCTAssertEqual(CourseDisplayName.name("", catalog), "Course ")
    }
}
