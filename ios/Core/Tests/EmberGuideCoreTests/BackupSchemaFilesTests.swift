import XCTest
@testable import EmberGuideCore
final class BackupSchemaFilesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(BackupSchemaFiles.required(["grade_reviews.json","spark_history.json","canvas_cache.json"],version:1),["canvas_cache.json"])
        XCTAssertEqual(BackupSchemaFiles.required(["grade_reviews.json"],version:7),[])
        XCTAssertNil(BackupSchemaFiles.required([],version:4))
        XCTAssertEqual(BackupSchemaFiles.required(["grade_reviews.json"],version:8),["grade_reviews.json"])
    }
    func testEdgeCase() {
    XCTAssertEqual(BackupSchemaFiles.required(["spark_history.json", "canvas_cache.json"], version: 3), ["canvas_cache.json"])
}
}
