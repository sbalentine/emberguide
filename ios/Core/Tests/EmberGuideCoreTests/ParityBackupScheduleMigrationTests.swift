import XCTest
@testable import EmberGuideCore
final class ParityBackupScheduleMigrationTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(BackupScheduleMigration.enabled(modern:true, legacy:nil), true) }
    func testBoundary1() { XCTAssertEqual(BackupScheduleMigration.enabled(modern:false, legacy:false), false) }
}
