import XCTest
@testable import EmberGuideCore
final class ParityManualCourseEditorTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ManualCourseEditor.fields(name: "  Math 101  ", now: "2024-01-02T03:04:05Z"), ["name":"Math 101","updated_at":"2024-01-02T03:04:05Z"]) }
    func testBoundary1() { XCTAssertEqual(ManualCourseEditor.fields(name: "ああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああ", now: "t"), ["name":"ああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああああ","updated_at":"t"]) }
}
