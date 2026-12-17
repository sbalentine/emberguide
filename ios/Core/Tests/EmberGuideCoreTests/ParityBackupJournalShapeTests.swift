import XCTest
@testable import EmberGuideCore
final class ParityBackupJournalShapeTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(BackupJournalShape.valid(types:["next_id":"integer"]), false) }
    func testBoundary1() { XCTAssertEqual(BackupJournalShape.valid(types:["next_id":"integer","events":"string"]), false) }
}
