import XCTest
@testable import EmberGuideCore
final class ParityBackupManifestNamesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(BackupManifestNames.error(expected: ["a"], entries: ["a", "b"], manifest: ["a", "b"]), "The backup file list is incomplete or invalid.") }
    func testBoundary1() { XCTAssertEqual(BackupManifestNames.error(expected: [], entries: [], manifest: nil), "The backup manifest does not match its files.") }
}
