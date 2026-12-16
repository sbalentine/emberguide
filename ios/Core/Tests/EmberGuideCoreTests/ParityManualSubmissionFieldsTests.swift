import XCTest
@testable import EmberGuideCore
final class ParityManualSubmissionFieldsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ManualSubmissionFields.fields(id:"42", completed:true, updated:"2023-12-31T23:59:59.000Z"), ["assignment_id":"manual-42","workflow_state":"submitted","submitted_at":"2023-12-31T23:59:59.000Z"]) }
    func testBoundary1() { XCTAssertEqual(ManualSubmissionFields.fields(id:"9", completed:true, updated:""), ["assignment_id":"manual-9","workflow_state":"submitted","submitted_at":""]) }
}
