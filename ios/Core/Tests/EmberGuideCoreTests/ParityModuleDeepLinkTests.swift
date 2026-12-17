import XCTest
@testable import EmberGuideCore
final class ParityModuleDeepLinkTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleDeepLink.path("a b", module:"c/d", item:nil, kind:"Page"), "/courses/a%20b/modules/c%2Fd") }
    func testBoundary1() { XCTAssertEqual(ModuleDeepLink.path("7", module:"8", item:"", kind:"Page"), "/courses/7/modules/items/") }
}
