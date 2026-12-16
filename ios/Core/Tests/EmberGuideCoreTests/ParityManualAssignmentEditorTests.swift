import XCTest
@testable import EmberGuideCore
final class ParityManualAssignmentEditorTests: XCTestCase {
    func testBoundary0() { XCTAssertNil(ManualAssignmentEditor.fields(name:"  ",course:"c1",classes:["c1"],dueISO:"2024-09-01T08:30:00Z",complete:"false",now:"2024-08-31T12:00:00Z")) }
    func testBoundary1() { XCTAssertEqual(ManualAssignmentEditor.fields(name:"Homework 3",course:"c2",classes:["c1","c2"],dueISO:"2024-12-31T23:59:59Z",complete:nil,now:"2024-12-30T00:00:00Z"), ["course_id":"c2","name":"Homework 3","due_at":"2024-12-31T23:59:59Z","completed":"false","updated_at":"2024-12-30T00:00:00Z"]) }
}
