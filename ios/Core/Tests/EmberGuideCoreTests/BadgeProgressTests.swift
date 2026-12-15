import XCTest
@testable import EmberGuideCore
final class BadgeProgressTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(BadgeProgress.values(1,total:4,goals:[10,50]),[10,25])
        XCTAssertEqual(BadgeProgress.values(1,total:0,goals:[10,25]),[0,0])
        XCTAssertEqual(BadgeProgress.values(1,total:8,goals:[50]),[12.5])
    }
    func testEdgeCase() {
    XCTAssertEqual(BadgeProgress.values(5, total: -3, goals: [10, 20]), [0.0, 0.0])
}
}
