import XCTest
@testable import EmberGuideCore
final class FeedSubmissionBatchTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(FeedSubmissionBatch.types(previous:false,complete:true,newComments:1),["assignment_submitted","teacher_feedback_added"])
        XCTAssertEqual(FeedSubmissionBatch.types(previous:nil,complete:true,newComments:1),[])
        XCTAssertEqual(FeedSubmissionBatch.types(previous:true,complete:true,newComments:0),[])
    }
    func testEdgeCase() {
    let result = FeedSubmissionBatch.types(previous: false, complete: true, newComments: 3)
    XCTAssertEqual(result, ["assignment_submitted", "teacher_feedback_added", "teacher_feedback_added", "teacher_feedback_added"])
    XCTAssertEqual(FeedSubmissionBatch.types(previous: true, complete: false, newComments: 2), ["teacher_feedback_added", "teacher_feedback_added"])
}
}
