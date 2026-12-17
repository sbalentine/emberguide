import XCTest
@testable import EmberGuideCore
final class ModuleIndentedSpanTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleIndentedSpan.indices(depth:[0,1,2,0,1],header:0),[1,2])
        XCTAssertEqual(ModuleIndentedSpan.indices(depth:[],header:1),[])
    }
    func testEdgeCase() {
        XCTAssertEqual(ModuleIndentedSpan.indices(depth: [2, 1, 3], header: 2), [])
        XCTAssertEqual(ModuleIndentedSpan.indices(depth: [0, 1, 1, 2], header: 0), [1, 2, 3])
        XCTAssertEqual(ModuleIndentedSpan.indices(depth: [3], header: 3), [])
    }
}
