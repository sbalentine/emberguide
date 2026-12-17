import XCTest
@testable import EmberGuideCore
final class ClosureEventRecordTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ClosureEventRecord.record(day:"2026-01-02",label:nil),["title":"No school","start_date":"2026-01-02","end_date":"2026-01-02","description":"No school. Added in Calendar settings.","location":""])
        XCTAssertEqual(ClosureEventRecord.record(day:"X",label:"Break"),["title":"Break","start_date":"X","end_date":"X","description":"No school. Added in Calendar settings.","location":""])
    }
    func testEdgeCase() {
    let result = ClosureEventRecord.record(day: "2026-07-04", label: "")
    XCTAssertEqual(result["title"], "")
    XCTAssertEqual(result["start_date"], "2026-07-04")
    XCTAssertEqual(result["end_date"], "2026-07-04")
    XCTAssertEqual(result["description"], "No school. Added in Calendar settings.")
    XCTAssertEqual(result["location"], "")
}
}
