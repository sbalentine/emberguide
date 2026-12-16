import XCTest
@testable import EmberGuideCore
final class BackupCalendarShapeTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(BackupCalendarShape.valid(types:[:]),true)
        XCTAssertEqual(BackupCalendarShape.valid(types:["feed_url":"null"]),false)
        XCTAssertEqual(BackupCalendarShape.valid(types:["feed_url":"string","excluded_keywords":"array"]),true)
    }
    func testEdgeCase() {
    XCTAssertEqual(BackupCalendarShape.valid(types: [:]), true)
    XCTAssertEqual(BackupCalendarShape.valid(types: ["feed_url": "null"]), false)
    XCTAssertEqual(BackupCalendarShape.valid(types: ["feed_url": "string", "excluded_keywords": "array"]), true)
    XCTAssertEqual(BackupCalendarShape.valid(types: ["excluded_keywords": "string"]), false)
}
}
