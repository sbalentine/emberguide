import XCTest
@testable import EmberGuideCore
final class ParityBackupRecipientMigrationTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(BackupRecipientMigration.raw(modern:"  ", legacy:"old@example.com"), "  ") }
    func testBoundary1() { XCTAssertEqual(BackupRecipientMigration.raw(modern:"a@example.com", legacy:nil), "a@example.com") }
}
