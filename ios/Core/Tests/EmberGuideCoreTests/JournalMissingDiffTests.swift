import XCTest
@testable import EmberGuideCore
final class JournalMissingDiffTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(JournalMissingDiff.changes(old:[1,2],new:[2,3]),[1:"assignment_no_longer_missing",3:"assignment_missing"])
        XCTAssertEqual(JournalMissingDiff.changes(old:nil,new:[2]),[:])
    }
    func testEdgeCase() {
    let transition = JournalMissingDiff.changes(old: [1, 2, 3], new: [3, 4])
    XCTAssertEqual(transition[4], "assignment_missing")
    XCTAssertEqual(transition[1], "assignment_no_longer_missing")
    XCTAssertNil(transition[3])
    XCTAssertTrue(JournalMissingDiff.changes(old: [], new: []).isEmpty)
}
}
