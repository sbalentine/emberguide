import XCTest
@testable import EmberGuideCore
final class ParityBackupManualShapeTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(BackupManualShape.valid(types:[:]), false) }
    func testBoundary1() { XCTAssertEqual(BackupManualShape.valid(types:["assignments":"object"]), false) }
}
