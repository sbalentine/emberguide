import XCTest
@testable import EmberGuideCore
final class ParityModulePaginationTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModulePagination.needed(included:0, expected:1), true) }
    func testBoundary1() { XCTAssertEqual(ModulePagination.needed(included:0, expected:0), false) }
}
