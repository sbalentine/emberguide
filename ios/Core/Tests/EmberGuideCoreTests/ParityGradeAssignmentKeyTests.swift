import XCTest
@testable import EmberGuideCore
final class ParityGradeAssignmentKeyTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradeAssignmentKey.key(" 7 ", custom: false), "canvas- 7 ") }
    func testBoundary1() { XCTAssertEqual(GradeAssignmentKey.key("canvas-7", custom: true), "canvas-7") }
}
