import XCTest
@testable import EmberGuideCore
final class ParityModuleIndentedSpanTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleIndentedSpan.indices(depth:[2,3,1,2,2], header:2), [1]) }
    func testBoundary1() { XCTAssertEqual(ModuleIndentedSpan.indices(depth:[1,2,3,4], header:1), [1,2,3]) }
}
