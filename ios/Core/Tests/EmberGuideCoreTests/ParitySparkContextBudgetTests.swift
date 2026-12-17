import XCTest
@testable import EmberGuideCore
final class ParitySparkContextBudgetTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkContextBudget.trim(text:"ab  cd", limit:4), "ab\n…(trimmed to fit)") }
    func testBoundary1() { XCTAssertEqual(SparkContextBudget.trim(text:"ab  ", limit:4), "ab  ") }
}
