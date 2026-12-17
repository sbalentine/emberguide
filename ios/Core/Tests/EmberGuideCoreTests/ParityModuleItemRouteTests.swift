import XCTest
@testable import EmberGuideCore
final class ParityModuleItemRouteTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleItemRoute.path(course:"", item:"3", kind:"Page"), "/courses//modules/items/3") }
    func testBoundary1() { XCTAssertEqual(ModuleItemRoute.path(course:"5", item:"6", kind:"subheader"), "/courses/5/modules/items/6") }
}
