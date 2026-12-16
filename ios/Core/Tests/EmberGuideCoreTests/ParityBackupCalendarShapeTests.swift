import XCTest
@testable import EmberGuideCore
final class ParityBackupCalendarShapeTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(BackupCalendarShape.valid(types:["feed_url":"array"]), false) }
    func testBoundary1() { XCTAssertEqual(BackupCalendarShape.valid(types:["excluded_keywords":"array"]), true) }
}
