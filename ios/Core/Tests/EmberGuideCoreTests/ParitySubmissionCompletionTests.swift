import XCTest
@testable import EmberGuideCore
final class ParitySubmissionCompletionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SubmissionCompletion.indices(statuses:["not-submitted","missing-status"]), []) }
    func testBoundary1() { XCTAssertEqual(SubmissionCompletion.indices(statuses:["graded"]), [0]) }
}
