import XCTest
@testable import EmberGuideCore
final class SparkClassNoteIDsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkClassNoteIDs.valid(ids:["a","b"]),true)
        XCTAssertEqual(SparkClassNoteIDs.valid(ids:[""]),false)
        XCTAssertEqual(SparkClassNoteIDs.valid(ids:[String(repeating:"a",count:101)]),false)
    }
    func testEdgeCase() {
    let oversized = String(repeating: "a", count: 101)
    XCTAssertFalse(SparkClassNoteIDs.valid(ids: [oversized]))
    let overflow = (0..<101).map { _ in "a" }
    XCTAssertFalse(SparkClassNoteIDs.valid(ids: overflow))
    XCTAssertTrue(SparkClassNoteIDs.valid(ids: ["a\u{0301}", "b"]))
}
}
