import XCTest
@testable import EmberGuideCore
final class ParityVisibleCourseGroupsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(VisibleCourseGroups.filtered(["c1":["a1"], "c2":["a2"]], hidden: ["zz"]), ["c1":["a1"], "c2":["a2"]]) }
    func testBoundary1() { XCTAssertEqual(VisibleCourseGroups.filtered(["c1":[], "c2":["a1"]], hidden: ["c1"]), ["c2":["a1"]]) }
}
