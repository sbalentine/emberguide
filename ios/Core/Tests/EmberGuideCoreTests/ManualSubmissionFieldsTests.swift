import XCTest
@testable import EmberGuideCore
final class ManualSubmissionFieldsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ManualSubmissionFields.fields(id:"1",completed:true,updated:"T"),["assignment_id":"manual-1","workflow_state":"submitted","submitted_at":"T"])
        XCTAssertNil(ManualSubmissionFields.fields(id:"2",completed:false,updated:"T"))
    }
    func testEdgeCase() {
    let result = ManualSubmissionFields.fields(id: "", completed: true, updated: "")
    XCTAssertEqual(result?["assignment_id"], "manual-")
    XCTAssertEqual(result?["submitted_at"], "")
    XCTAssertEqual(result?.count, 3)
    XCTAssertNil(result?["assignment"])
}
}
