import XCTest
@testable import EmberGuideCore
final class PlannerTitleTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(PlannerTitle.title(nil,nil,nil,nil),"Untitled Assignment")
        XCTAssertEqual(PlannerTitle.title("A","B",nil,nil),"A")
        XCTAssertEqual(PlannerTitle.title(nil,nil,"","D"),"")
    }
    func testEdgeCase() {
    XCTAssertEqual(PlannerTitle.title(nil, "B", "C", "D"), "B")
    XCTAssertEqual(PlannerTitle.title("", "B", "C", "D"), "")
}
}
