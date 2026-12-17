import XCTest
@testable import EmberGuideCore
final class ParityBackupSchemaFilesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(BackupSchemaFiles.required(["canvas_cache.json", "achievement_history.json", "timetable.json"], version:2), ["canvas_cache.json", "timetable.json"]) }
    func testBoundary1() { XCTAssertNil(BackupSchemaFiles.required(["student_settings.json", "spark_settings.json"], version:9)) }
}
