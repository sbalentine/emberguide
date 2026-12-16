import XCTest
@testable import EmberGuideCore

final class SparkContextBudgetTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkContextBudget.trim(text:"abc def",limit:4),"abc\n…(trimmed to fit)")
        XCTAssertEqual(SparkContextBudget.trim(text:"abc",limit:3),"abc")
    }
    func testEdgeCase() {
        XCTAssertEqual(SparkContextBudget.trim(text:"e\u{301}x",limit:2),"e\u{301}\n…(trimmed to fit)")
        XCTAssertEqual(SparkContextBudget.trim(text:" A",limit:0),"\n…(trimmed to fit)")
        XCTAssertEqual(SparkContextBudget.trim(text:"  A\txyz",limit:4),"  A\n…(trimmed to fit)")
    }
}
