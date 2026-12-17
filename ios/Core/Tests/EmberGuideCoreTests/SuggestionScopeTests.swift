import XCTest
@testable import EmberGuideCore
final class SuggestionScopeTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SuggestionScope.courses(visible:[2,1,3],weighted:[1,2],pending:[2,3]),[2])
        XCTAssertEqual(SuggestionScope.courses(visible:[],weighted:[1],pending:[1]),[])
    }
    func testEdgeCase() {
    XCTAssertEqual(SuggestionScope.courses(visible: [4, 4, 2, 9], weighted: [9, 4], pending: [4, 9, 7]), [4, 9])
    XCTAssertEqual(SuggestionScope.courses(visible: [1, 2, 3], weighted: [3, 2, 1], pending: [1, 3]), [1, 3])
    XCTAssertEqual(SuggestionScope.courses(visible: [8], weighted: [8], pending: []), [])
}
}
