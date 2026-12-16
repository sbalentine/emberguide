import XCTest
@testable import EmberGuideCore
final class ParityDashboardCourseLookupTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DashboardCourseLookup.names(rows:[(0,""),(3,"Zed"),(0,"A")]), ["0":"A","3":"Zed"]) }
    func testBoundary1() { XCTAssertEqual(DashboardCourseLookup.names(rows:[(-1,"Old"),(0,"Zero"),(-1,"New")]), ["-1":"New","0":"Zero"]) }
}
