import XCTest
@testable import EmberGuideCore
final class BackupAchievementShapeTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(BackupAchievementShape.valid(threshold:60,datesValid:true,overridesValid:true,labelsValid:true),true)
        XCTAssertEqual(BackupAchievementShape.valid(threshold:101,datesValid:true,overridesValid:true,labelsValid:true),false)
        XCTAssertEqual(BackupAchievementShape.valid(threshold:80,datesValid:true,overridesValid:false,labelsValid:true),false)
    }
    func testEdgeCase() {
    XCTAssertFalse(BackupAchievementShape.valid(threshold: nil, datesValid: true, overridesValid: true, labelsValid: true))
    XCTAssertFalse(BackupAchievementShape.valid(threshold: 59, datesValid: true, overridesValid: true, labelsValid: true))
    XCTAssertTrue(BackupAchievementShape.valid(threshold: 100, datesValid: true, overridesValid: true, labelsValid: true))
    XCTAssertFalse(BackupAchievementShape.valid(threshold: 60, datesValid: true, overridesValid: true, labelsValid: false))
}
}
