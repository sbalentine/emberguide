import XCTest
@testable import EmberGuideCore
final class ModuleLinkTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleLink.assignment("Assignment",23,1),23)
        XCTAssertEqual(ModuleLink.assignment("Quiz",23,1),1)
        XCTAssertNil(ModuleLink.assignment("Page",5,6))
    }
    func testEdgeCase() {
    XCTAssertEqual(ModuleLink.assignment("Assignment", 23, 1), 23)
    XCTAssertEqual(ModuleLink.assignment("Quiz", 23, 1), 1)
    XCTAssertNil(ModuleLink.assignment("Page", 5, 6))
    XCTAssertNil(ModuleLink.assignment("Assignment", nil, 1))
}
}
