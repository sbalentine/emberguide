import XCTest
@testable import EmberGuideCore
final class SuggestionUnchangedNamesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SuggestionUnchangedNames.eligible(request:["a":"X","b":"Y","c":"Z"],current:["a":"X","b":"Q","c":"Z"],manual:["c":"w"]),["a"])
        XCTAssertEqual(SuggestionUnchangedNames.eligible(request:[:],current:[:],manual:[:]),[])
    }
    func testEdgeCase() {
        let result = SuggestionUnchangedNames.eligible(request: ["a": "X"], current: ["a": "X"], manual: ["a": "w"])
        XCTAssertTrue(result.isEmpty)
    }
}
