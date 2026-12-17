import XCTest
@testable import EmberGuideCore
final class ParityVisibleDashboardCollectionsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(VisibleDashboardCollections.filterRows(groups:["grades":["b","a"],"notes":["a"]],hidden:[]), ["grades":["b","a"],"notes":["a"]]) }
    func testBoundary1() { XCTAssertEqual(VisibleDashboardCollections.filterRows(groups:["missing":["c1","c2"],"todo":["c2"],"notes":["c1"]],hidden:["c2"]), ["missing":["c1"],"todo":[],"notes":["c1"],"grades":[],"upcoming":[]]) }
}
