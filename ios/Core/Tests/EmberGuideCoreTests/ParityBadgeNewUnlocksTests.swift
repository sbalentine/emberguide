import XCTest
@testable import EmberGuideCore
final class ParityBadgeNewUnlocksTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(BadgeNewUnlocks.ids(group:"o",goals:[2,1],value:2.0,previous:[]), ["o-2","o-1"]) }
    func testBoundary1() { XCTAssertEqual(BadgeNewUnlocks.ids(group:"p",goals:[3,4],value:2.9999999999,previous:[]), []) }
}
