import XCTest
@testable import EmberGuideCore
final class BackupJournalShapeTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(BackupJournalShape.valid(types:["next_id":"integer","events":"array"]),true)
        XCTAssertEqual(BackupJournalShape.valid(types:["next_id":"string","events":"array"]),false)
    }
    func testEdgeCase() {
        XCTAssertTrue(BackupJournalShape.valid(types: ["next_id": "integer", "events": "array", "label": "string"]))
    }
}
