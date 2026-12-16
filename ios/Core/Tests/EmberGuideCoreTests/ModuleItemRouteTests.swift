import XCTest
@testable import EmberGuideCore
final class ModuleItemRouteTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleItemRoute.path(course:"1",item:"2",kind:"Quiz"),"/courses/1/modules/items/2")
        XCTAssertNil(ModuleItemRoute.path(course:"1",item:"2",kind:"SubHeader"))
    }
    func testEdgeCase() {
    XCTAssertEqual(ModuleItemRoute.path(course: "42", item: "7", kind: "Assignment"), "/courses/42/modules/items/7")
}
}
