import XCTest
@testable import EmberGuideCore
final class SubmissionLabelTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SubmissionLabel.status(true,50,true,"submitted",true),"missing-status")
        XCTAssertEqual(SubmissionLabel.status(false,0,false,nil,false),"graded")
        XCTAssertEqual(SubmissionLabel.status(false,nil,true,"submitted",true),"late-status")
        XCTAssertEqual(SubmissionLabel.status(false,nil,false,nil,false),"not-submitted")
    }
    func testEdgeCase() {
    XCTAssertEqual(SubmissionLabel.status(false, 0.0, false, "unsubmitted", true), "graded")
    XCTAssertEqual(SubmissionLabel.status(false, nil, true, "graded", false), "not-submitted")
    XCTAssertEqual(SubmissionLabel.status(false, nil, false, "submitted", false), "submitted")
}
}
