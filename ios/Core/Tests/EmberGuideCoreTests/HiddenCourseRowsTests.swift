import XCTest
@testable import EmberGuideCore
final class HiddenCourseRowsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(HiddenCourseRows.visible(["1","2",nil,"1"],hidden:["1"]),[1,2])
        XCTAssertEqual(HiddenCourseRows.visible([nil,"a"],hidden:[""]),[1])
    }
    func testEdgeCase() {
    XCTAssertEqual(HiddenCourseRows.visible(["a", "b", "a"], hidden: ["b"]), [0, 2])
}
}
