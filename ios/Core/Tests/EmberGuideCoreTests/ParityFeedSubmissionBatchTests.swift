import XCTest
@testable import EmberGuideCore
final class ParityFeedSubmissionBatchTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(FeedSubmissionBatch.types(previous:false, complete:false, newComments:0), []) }
    func testBoundary1() { XCTAssertEqual(FeedSubmissionBatch.types(previous:true, complete:false, newComments:1), ["teacher_feedback_added"]) }
}
