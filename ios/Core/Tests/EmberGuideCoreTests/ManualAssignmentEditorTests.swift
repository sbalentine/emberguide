import XCTest
@testable import EmberGuideCore
final class ManualAssignmentEditorTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ManualAssignmentEditor.fields(name:" Lab ",course:"a",classes:["a"],dueISO:"d",complete:"true",now:"t"),["course_id":"a","name":"Lab","due_at":"d","completed":"true","updated_at":"t"])
        XCTAssertNil(ManualAssignmentEditor.fields(name:"X",course:"a",classes:[],dueISO:"d",complete:nil,now:"t"))
    }
    func testEdgeCase() {
    let result = ManualAssignmentEditor.fields(name: String(repeating: "x", count: 256), course: "a", classes: ["a"], dueISO: "2024-01-01T00:00:00Z", complete: "true", now: "t")
    XCTAssertNil(result)
}
}
