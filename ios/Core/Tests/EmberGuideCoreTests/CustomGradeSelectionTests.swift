import XCTest
@testable import EmberGuideCore
final class CustomGradeSelectionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CustomGradeSelection.indices(courses:["a","b","a"],visible:["a"]),[0,2])
        XCTAssertEqual(CustomGradeSelection.indices(courses:["a"],visible:[]),[])
    }
    func testEdgeCase() {
    XCTAssertEqual(CustomGradeSelection.indices(courses: [], visible: ["a"]), [])
    XCTAssertEqual(CustomGradeSelection.indices(courses: ["a", "b", "c"], visible: ["c", "a"]), [0, 2])
    XCTAssertEqual(CustomGradeSelection.indices(courses: ["a", "a"], visible: ["a", "a"]), [0, 1])
}
}
