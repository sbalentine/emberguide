import XCTest
@testable import EmberGuideCore
final class JournalSubmissionDiffTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(JournalSubmissionDiff.submitted(old:[1:false,2:true],new:[1:true,2:true,3:true]),[1])
        XCTAssertEqual(JournalSubmissionDiff.submitted(old:[:],new:[2:true]),[])
    }
    func testEdgeCase() {
        XCTAssertEqual(
            JournalSubmissionDiff.submitted(old: [1: true, 2: false, 3: false], new: [1: false, 2: true, 3: true, 4: true]),
            [2, 3]
        )
    }
}
