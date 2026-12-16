import XCTest
@testable import EmberGuideCore

final class BackupPreflightTests: XCTestCase {
    func testVersionedLists() throws {
        let names = BackupPayloadNames.names()
        for version in [1, 2, 3, 5, 6, 7, 8] {
            let files = try XCTUnwrap(BackupSchemaFiles.required(names, version: version))
            let entries: [BackupPreflight.Entry] = (files + ["manifest.json"]).map { ($0, false, 1, 1) }
            XCTAssertNil(BackupPreflight.error(entries: entries, version: version, manifestFiles: files.reversed()))
            XCTAssertNotNil(BackupPreflight.error(entries: entries, version: version, manifestFiles: []))
            XCTAssertNotNil(BackupPreflight.error(entries: entries + entries, version: version, manifestFiles: files))
        }
    }

    func testLimitsIncludeManifest() {
        let mb = 1024 * 1024
        let entries: [BackupPreflight.Entry] = [("manifest.json", false, 1, 6 * mb),
            ("canvas_cache.json", false, 1, 10 * mb), ("grade_reviews.json", false, 1, 10 * mb)]
        XCTAssertEqual(BackupPreflight.error(entries: entries, version: 8, manifestFiles: nil),
                       "The backup expands beyond 25 MB.")
        XCTAssertNotNil(BackupPreflight.error(entries: [("manifest.json", false, -1, Int.max)], version: 8, manifestFiles: nil))
    }
}
