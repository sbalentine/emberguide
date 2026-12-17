import XCTest
@testable import EmberGuideCore
final class ParityHiddenCourseIDsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(HiddenCourseIDs.sortedIDs(["01", "1", "0", "1"]), ["0", "01", "1"]) }
    func testBoundary1() { XCTAssertEqual(HiddenCourseIDs.sortedIDs(["a", "A", "a", "B"]), ["A", "B", "a"]) }
}
