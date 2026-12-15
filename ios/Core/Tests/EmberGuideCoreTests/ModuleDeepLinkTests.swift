import XCTest
@testable import EmberGuideCore
final class ModuleDeepLinkTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleDeepLink.path("3",module:"5",item:nil,kind:nil),"/courses/3/modules/5")
        XCTAssertEqual(ModuleDeepLink.path("3",module:"5",item:"9",kind:"Page"),"/courses/3/modules/items/9")
        XCTAssertNil(ModuleDeepLink.path("3",module:"5",item:"9",kind:"SubHeader"))
    }
    func testEdgeCase() {
    XCTAssertEqual(
        ModuleDeepLink.path("c/1", module: "m 2", item: nil, kind: "Page"),
        "/courses/c%2F1/modules/m%202"
    )
}
}
