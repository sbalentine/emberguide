import XCTest
@testable import EmberGuideCore
final class ParityHiddenCourseRowsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(HiddenCourseRows.visible(["a", nil, "b"], hidden: []), [0, 1, 2]) }
    func testBoundary1() { XCTAssertEqual(HiddenCourseRows.visible([nil, "", "b"], hidden: [""]), [2]) }
}
