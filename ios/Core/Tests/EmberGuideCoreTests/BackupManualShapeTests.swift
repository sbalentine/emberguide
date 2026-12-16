import XCTest
@testable import EmberGuideCore
final class BackupManualShapeTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(BackupManualShape.valid(types:["courses":"object","assignments":"object"]),true)
        XCTAssertEqual(BackupManualShape.valid(types:["courses":"object"]),false)
    }
    func testEdgeCase() {
    let mismatched: [String: String] = ["courses": "object", "assignments": "string"]
    XCTAssertFalse(BackupManualShape.valid(types: mismatched))
    XCTAssertTrue(BackupManualShape.valid(types: ["courses": "object", "assignments": "object", "meta": "array"]))
}
}
