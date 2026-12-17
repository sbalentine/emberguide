import XCTest
@testable import EmberGuideCore
final class ParityAchievementGradesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(AchievementGrades.indices([(2, nil, false, false, 4, 0)]), []) }
    func testBoundary1() { XCTAssertEqual(AchievementGrades.indices([(5, nil, false, false, 3, 6), (8, nil, false, false, 3, 6)]), [1, 0]) }
}
