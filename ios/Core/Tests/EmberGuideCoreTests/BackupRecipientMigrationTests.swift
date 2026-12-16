import XCTest
@testable import EmberGuideCore
final class BackupRecipientMigrationTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(BackupRecipientMigration.raw(modern:"",legacy:"old"),"")
        XCTAssertEqual(BackupRecipientMigration.raw(modern:nil,legacy:"old"),"old")
    }
    func testEdgeCase() {
    XCTAssertEqual(BackupRecipientMigration.raw(modern: nil, legacy: nil), "")
    XCTAssertEqual(BackupRecipientMigration.raw(modern: "new@example.com", legacy: "old@example.com"), "new@example.com")
}
}
