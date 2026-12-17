import XCTest
@testable import EmberGuideCore
final class ParityBackupAchievementShapeTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(BackupAchievementShape.valid(threshold:61, datesValid:false, overridesValid:true, labelsValid:true), false) }
    func testBoundary1() { XCTAssertEqual(BackupAchievementShape.valid(threshold:99, datesValid:true, overridesValid:true, labelsValid:false), false) }
}
