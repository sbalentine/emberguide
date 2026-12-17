import XCTest
@testable import EmberGuideCore
final class BackupOverrideShapeTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(BackupOverrideShape.valid(types:[:],gradingValid:true),true)
        XCTAssertEqual(BackupOverrideShape.valid(types:["canvas":"null"],gradingValid:true),false)
        XCTAssertEqual(BackupOverrideShape.valid(types:[:],gradingValid:false),false)
    }
    func testEdgeCase() {
        XCTAssertTrue(BackupOverrideShape.valid(types: ["custom": "object", "canvas": "object"], gradingValid: true))
        XCTAssertFalse(BackupOverrideShape.valid(types: ["custom": "hash"], gradingValid: true))
        XCTAssertFalse(BackupOverrideShape.valid(types: ["custom": "array"], gradingValid: true))
    }

    func testUnrelatedFieldsDoNotInvalidateOverrides() {
        XCTAssertTrue(BackupOverrideShape.valid(types: ["canvas":"object", "note":"string"], gradingValid:true))
    }
}
