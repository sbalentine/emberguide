import XCTest
@testable import EmberGuideCore
final class JournalDetailsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(JournalDetails.merge(base:["a":"1","b":"2"],changes:["a":nil,"b":"3"]),["b":"3"])
        XCTAssertEqual(JournalDetails.merge(base:[:],changes:["c":""]),["c":""])
    }
    func testEdgeCase() {
    let merged = JournalDetails.merge(
        base: ["type": "submission", "course_id": "7", "note": "keep"],
        changes: ["course_id": nil, "note": ""]
    )
    XCTAssertEqual(merged, ["type": "submission", "note": ""])
    XCTAssertEqual(merged.count, 2)
    XCTAssertNil(merged["course_id"])
    XCTAssertEqual(JournalDetails.merge(base: ["a": "1"], changes: [:]), ["a": "1"])
    XCTAssertEqual(JournalDetails.merge(base: ["a": "1"], changes: ["a": ""])["a"], "")
    XCTAssertTrue(JournalDetails.merge(base: [:], changes: ["a": nil]).isEmpty)
}
}
