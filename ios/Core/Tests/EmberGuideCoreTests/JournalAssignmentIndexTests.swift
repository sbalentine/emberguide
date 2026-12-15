import XCTest
@testable import EmberGuideCore
final class JournalAssignmentIndexTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(JournalAssignmentIndex.index([("1","2"),(nil,"3"),("1","2")]),["1:2":2])
        XCTAssertEqual(JournalAssignmentIndex.index([("1",nil)]),[:])
    }
    func testEdgeCase() {
    let rows: [(String?, String?)] = [("a", "b"), (nil, "b"), ("a", "b")]
    let lookup = JournalAssignmentIndex.index(rows)
    XCTAssertEqual(lookup.count, 1)
    XCTAssertEqual(lookup["a:b"], 2)
    XCTAssertTrue(JournalAssignmentIndex.index([]).isEmpty)
    XCTAssertNil(lookup["a:c"])
}
}
