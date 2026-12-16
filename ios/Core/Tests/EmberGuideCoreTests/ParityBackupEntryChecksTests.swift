import XCTest
@testable import EmberGuideCore
final class ParityBackupEntryChecksTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(BackupEntryChecks.error("data/notes.txt",seen:[],allowed:["data/notes.txt"],directory:false,bytes:6,limit:5), "The backup contains an invalid file: data/notes.txt.") }
    func testBoundary1() { XCTAssertEqual(BackupEntryChecks.error("config.json",seen:[],allowed:["config.json"],directory:true,bytes:5,limit:5), "The backup contains an invalid file: config.json.") }
}
