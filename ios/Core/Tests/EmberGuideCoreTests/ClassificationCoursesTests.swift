import XCTest
@testable import EmberGuideCore
final class ClassificationCoursesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ClassificationCourses.indices(ids:["a","b","c"],visible:["a","b"],weighted:["a","c"]),[0])
        XCTAssertEqual(ClassificationCourses.indices(ids:[],visible:[],weighted:[]),[])
    }
    func testEdgeCase() {
    let result = ClassificationCourses.indices(ids: ["x", "y", "z"], visible: ["y", "z"], weighted: ["z", "y"])
    XCTAssertEqual(result, [1, 2])
}
}
