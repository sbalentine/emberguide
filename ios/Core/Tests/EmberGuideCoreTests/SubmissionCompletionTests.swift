import XCTest
@testable import EmberGuideCore
final class SubmissionCompletionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SubmissionCompletion.indices(statuses:["not-submitted","graded","missing-status","late"]),[1,3])
        XCTAssertEqual(SubmissionCompletion.indices(statuses:[]),[])
    }
    func testEdgeCase() {
    let result = SubmissionCompletion.indices(statuses: ["missing-status", "graded"])
    XCTAssertEqual(result, [1])
}
}
