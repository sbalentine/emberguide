import XCTest
@testable import EmberGuideCore
final class ModuleAccessTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleAccess.allowed(nil,locked:false),false)
        XCTAssertEqual(ModuleAccess.allowed("/page",locked:nil),true)
        XCTAssertEqual(ModuleAccess.allowed("/quiz",locked:true),false)
    }
    func testEdgeCase() {
    XCTAssertEqual(ModuleAccess.allowed("/page", locked: false), true)
}
}
