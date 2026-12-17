import XCTest
@testable import EmberGuideCore
final class JournalSubmissionTransitionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(JournalSubmissionTransition.posted(previous:nil,current:true),false)
        XCTAssertEqual(JournalSubmissionTransition.posted(previous:false,current:true),true)
        XCTAssertEqual(JournalSubmissionTransition.posted(previous:true,current:true),false)
    }
    func testEdgeCase() {
    XCTAssertEqual(JournalSubmissionTransition.posted(previous: true, current: false), false)
}
}
