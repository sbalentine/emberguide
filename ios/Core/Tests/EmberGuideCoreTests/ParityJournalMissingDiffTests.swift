import XCTest
@testable import EmberGuideCore
final class ParityJournalMissingDiffTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(JournalMissingDiff.changes(old:[], new:[7, 8]), [7: "assignment_missing", 8: "assignment_missing"]) }
    func testBoundary1() { XCTAssertEqual(JournalMissingDiff.changes(old:[5, 6], new:[5]), [6: "assignment_no_longer_missing"]) }
}
