import XCTest
@testable import EmberGuideCore
final class SuggestionEditGuardTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SuggestionEditGuard.valid(enabled:true,weighted:true,original:["a":"Quiz"],latest:["a":"Test"]),false)
        XCTAssertEqual(SuggestionEditGuard.valid(enabled:true,weighted:true,original:["a":"Lab"],latest:["a":"Lab"]),true)
    }
    func testEdgeCase() {
    XCTAssertEqual(SuggestionEditGuard.valid(enabled: true, weighted: true, original: ["a": "Lab", "b": "Quiz"], latest: ["a": "Lab", "b": "Test"]), false)
    XCTAssertEqual(SuggestionEditGuard.valid(enabled: true, weighted: true, original: [:], latest: [:]), true)
    XCTAssertEqual(SuggestionEditGuard.valid(enabled: true, weighted: false, original: ["a": "Lab"], latest: ["a": "Lab"]), false)
    XCTAssertEqual(SuggestionEditGuard.valid(enabled: true, weighted: true, original: ["a": "Lab"], latest: ["a": "Lab", "b": "Quiz"]), false)
}
}
