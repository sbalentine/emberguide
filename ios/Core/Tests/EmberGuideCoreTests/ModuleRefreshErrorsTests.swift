import XCTest
@testable import EmberGuideCore
final class ModuleRefreshErrorsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleRefreshErrors.errors(failed:["a","a"]),["a":"Could not refresh modules. Check Canvas access and try refreshing again."])
        XCTAssertEqual(ModuleRefreshErrors.errors(failed:[]),[:])
    }
    func testEdgeCase() {
    let result = ModuleRefreshErrors.errors(failed: ["b", "a", "b"])
    XCTAssertEqual(result.count, 2)
    XCTAssertEqual(result["a"], "Could not refresh modules. Check Canvas access and try refreshing again.")
    XCTAssertEqual(result["b"], "Could not refresh modules. Check Canvas access and try refreshing again.")
}
}
