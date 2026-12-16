import XCTest
@testable import EmberGuideCore
final class ParitySparkNoteBudgetTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkNoteBudget.valid(student:"", notes:[""], perNote:0, total:0), true) }
    func testBoundary1() { XCTAssertEqual(SparkNoteBudget.valid(student:"a", notes:["e\u{301}"], perNote:1, total:5), false) }
}
