import XCTest
@testable import EmberGuideCore
final class ParityJournalSubmissionTransitionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(JournalSubmissionTransition.posted(previous:nil, current:false), false) }
    func testBoundary1() { XCTAssertEqual(JournalSubmissionTransition.posted(previous:false, current:false), false) }
}
