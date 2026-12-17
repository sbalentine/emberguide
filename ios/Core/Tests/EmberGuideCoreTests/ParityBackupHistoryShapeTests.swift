import XCTest
@testable import EmberGuideCore
final class ParityBackupHistoryShapeTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(BackupHistoryShape.valid(countTypes:["integer"], badgesValid:true), true) }
    func testBoundary1() { XCTAssertEqual(BackupHistoryShape.valid(countTypes:["string"], badgesValid:false), false) }
}
