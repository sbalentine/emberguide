import XCTest
@testable import EmberGuideCore
final class ParityBadgeProgressTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(BadgeProgress.values(3, total:6, goals:[25,75]), [25.0, 50.0]) }
    func testBoundary1() { XCTAssertEqual(BadgeProgress.values(7, total:8, goals:[50,100]), [50.0, 87.5]) }
}
