import XCTest
@testable import EmberGuideCore
final class ParityClosureEventRecordTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ClosureEventRecord.record(day:"2026-02-29", label:nil), ["title":"No school","start_date":"2026-02-29","end_date":"2026-02-29","description":"No school. Added in Calendar settings.","location":""]) }
    func testBoundary1() { XCTAssertEqual(ClosureEventRecord.record(day:"2026-12-25", label:"Holiday"), ["title":"Holiday","start_date":"2026-12-25","end_date":"2026-12-25","description":"No school. Added in Calendar settings.","location":""]) }
}
