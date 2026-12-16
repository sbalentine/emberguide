import XCTest
@testable import EmberGuideCore
final class ParityBackupOverrideShapeTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(BackupOverrideShape.valid(types:["canvas":"array"], gradingValid:true), false) }
    func testBoundary1() { XCTAssertEqual(BackupOverrideShape.valid(types:["custom":"object"], gradingValid:false), false) }
}
