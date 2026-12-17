import XCTest
@testable import EmberGuideCore
final class ManualCourseEditorTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ManualCourseEditor.fields(name:" Art ",now:"t"),["name":"Art","updated_at":"t"])
        XCTAssertNil(ManualCourseEditor.fields(name:" ",now:"t"))
    }
    func testEdgeCase() {
    let boundary = String(repeating: "a", count: 80)
    XCTAssertEqual(ManualCourseEditor.fields(name: boundary, now: "t")?["name"], boundary)
    let over = boundary + "b"
    XCTAssertNil(ManualCourseEditor.fields(name: over, now: "t"))
    XCTAssertNil(ManualCourseEditor.fields(name: "\t \n ", now: "t"))
}
}
