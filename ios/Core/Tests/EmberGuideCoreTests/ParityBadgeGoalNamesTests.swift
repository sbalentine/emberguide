import XCTest
@testable import EmberGuideCore
final class ParityBadgeGoalNamesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(BadgeGoalNames.names(group:"g", goals:[], titles:["Alpha"]), [:]) }
    func testBoundary1() { XCTAssertEqual(BadgeGoalNames.names(group:"g", goals:[7], titles:["Solo","Extra"]), ["g-7": "Solo"]) }
}
