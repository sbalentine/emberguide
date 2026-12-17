import XCTest
@testable import EmberGuideCore
final class ModuleCourseListTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleCourseList.visible(["manual-a","A","b"]),["A","b"])
        XCTAssertEqual(ModuleCourseList.visible(["xmanual-1","manual"]),["xmanual-1","manual"])
    }
    func testEdgeCase() {
    XCTAssertEqual(ModuleCourseList.visible(["manual-", "x", "manual-a"]), ["x"])
}
}
