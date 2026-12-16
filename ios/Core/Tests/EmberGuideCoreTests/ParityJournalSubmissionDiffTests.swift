import XCTest
@testable import EmberGuideCore
final class ParityJournalSubmissionDiffTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(JournalSubmissionDiff.submitted(old:[10:false, 2:false, 5:true], new:[2:true, 5:false, 10:true]), [2, 10]) }
    func testBoundary1() { XCTAssertEqual(JournalSubmissionDiff.submitted(old:[1:true, 2:true], new:[2:false, 3:true]), []) }
}
