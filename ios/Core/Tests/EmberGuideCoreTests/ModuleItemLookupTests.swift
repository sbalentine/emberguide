import XCTest
@testable import EmberGuideCore
final class ModuleItemLookupTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleItemLookup.position(modules:[[],["a","b"],["b"]],id:"b"),[1,1])
        XCTAssertNil(ModuleItemLookup.position(modules:[],id:"x"))
    }
    func testEdgeCase() {
    let result = ModuleItemLookup.position(modules: [["x", "y"], ["x"]], id: "x")
    XCTAssertEqual(result, [0, 0])
}
}
