import XCTest
@testable import EmberGuideCore
final class ParityModuleRefreshErrorsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleRefreshErrors.errors(failed:["math_101"]), ["math_101":"Could not refresh modules. Check Canvas access and try refreshing again."]) }
    func testBoundary1() { XCTAssertEqual(ModuleRefreshErrors.errors(failed:["A", "a"]), ["A":"Could not refresh modules. Check Canvas access and try refreshing again.","a":"Could not refresh modules. Check Canvas access and try refreshing again."]) }
}
