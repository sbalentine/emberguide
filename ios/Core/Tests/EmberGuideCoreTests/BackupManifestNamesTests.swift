import XCTest
@testable import EmberGuideCore
final class BackupManifestNamesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(BackupManifestNames.error(expected:["a"],entries:[],manifest:nil),"The backup file list is incomplete or invalid.")
        XCTAssertEqual(BackupManifestNames.error(expected:["a"],entries:["a"],manifest:nil),"The backup manifest does not match its files.")
        XCTAssertNil(BackupManifestNames.error(expected:["b","a"],entries:["a","b"],manifest:["b","a"]))
    }
    func testEdgeCase() {
    XCTAssertEqual(BackupManifestNames.error(expected: ["a"], entries: ["a"], manifest: ["a", "b"]), "The backup manifest does not match its files.")
}
}
