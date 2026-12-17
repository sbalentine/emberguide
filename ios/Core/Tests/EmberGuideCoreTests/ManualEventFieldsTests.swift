import XCTest
@testable import EmberGuideCore
final class ManualEventFieldsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ManualEventFields.fields(id:"1",course:"2",name:"Lab",due:"D"),["id":"manual-1","course_id":"manual-2","name":"Lab","due_at":"D"])
        XCTAssertEqual(ManualEventFields.fields(id:"a",course:"b",name:"X",due:"Y"),["id":"manual-a","course_id":"manual-b","name":"X","due_at":"Y"])
    }
    func testEdgeCase() {
    let result = ManualEventFields.fields(id: "", course: "", name: "", due: "")
    XCTAssertEqual(result, ["id": "manual-", "course_id": "manual-", "name": "", "due_at": ""])
    XCTAssertEqual(result.count, 4)
}
}
