import XCTest
@testable import EmberGuideCore
final class ModulePaginationTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModulePagination.needed(included:nil,expected:0),true)
        XCTAssertEqual(ModulePagination.needed(included:1,expected:2),true)
        XCTAssertEqual(ModulePagination.needed(included:0,expected:nil),false)
    }
    func testEdgeCase() {
    XCTAssertEqual(ModulePagination.needed(included: 3, expected: 3), false)
    XCTAssertTrue(ModulePagination.needed(included: nil, expected: nil))
    XCTAssertFalse(ModulePagination.needed(included: 5, expected: 0))
}
}
