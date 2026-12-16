import XCTest
@testable import EmberGuideCore
final class BackupEntryChecksTests: XCTestCase {
    func testContract() {
        XCTAssertNil(BackupEntryChecks.error("manifest.json",seen:[],allowed:[],directory:false,bytes:5,limit:5))
        XCTAssertEqual(BackupEntryChecks.error("a",seen:["a"],allowed:[],directory:false,bytes:1,limit:5),"The backup contains duplicate files.")
        XCTAssertEqual(BackupEntryChecks.error("x",seen:[],allowed:[],directory:true,bytes:6,limit:5),"The backup contains an unsupported file: x.")
    }
    func testEdgeCase() {
    XCTAssertNil(BackupEntryChecks.error("data/notes.txt", seen: [], allowed: ["data/notes.txt"], directory: false, bytes: 5, limit: 5))
}
}
