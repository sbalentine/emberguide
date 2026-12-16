import XCTest
@testable import EmberGuideCore
final class ParityWeeklyLinksTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(WeeklyLinks.indices(["Assignment","SubHeader","Assignment","Page"]), [0,2]) }
    func testBoundary1() { XCTAssertEqual(WeeklyLinks.indices(["File","Page","SubHeader","Announcement"]), [0,1,3]) }
}
