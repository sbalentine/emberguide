import XCTest
@testable import EmberGuideCore
final class BackupScheduleMigrationTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(BackupScheduleMigration.enabled(modern:false,legacy:true),false)
        XCTAssertEqual(BackupScheduleMigration.enabled(modern:nil,legacy:true),true)
    }
    func testEdgeCase() {
    XCTAssertFalse(BackupScheduleMigration.enabled(modern: nil, legacy: nil))
    XCTAssertTrue(BackupScheduleMigration.enabled(modern: true, legacy: false))
}
}
