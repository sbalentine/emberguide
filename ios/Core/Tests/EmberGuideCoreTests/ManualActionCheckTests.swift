import XCTest
@testable import EmberGuideCore
final class ManualActionCheckTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ManualActionCheck.error(action:"delete_assignment",id:"1",courses:[],assignments:[]),"Assignment not found")
        XCTAssertNil(ManualActionCheck.error(action:"create_course",id:"",courses:[],assignments:[]))
        XCTAssertEqual(ManualActionCheck.error(action:"unknown",id:"",courses:[],assignments:[]),"Invalid manual coursework action")
    }
    func testEdgeCase() {
    XCTAssertEqual(ManualActionCheck.error(action: "update_course", id: "c1", courses: ["c1", "c2"], assignments: []), nil)
    XCTAssertEqual(ManualActionCheck.error(action: "delete_course", id: "c3", courses: ["c1", "c2"], assignments: []), "Class not found")
    XCTAssertEqual(ManualActionCheck.error(action: "update_assignment", id: "a1", courses: [], assignments: ["a1"]), nil)
    XCTAssertEqual(ManualActionCheck.error(action: "delete_assignment", id: "a2", courses: [], assignments: ["a1"]), "Assignment not found")
}
}
