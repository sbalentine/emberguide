import XCTest
@testable import EmberGuideCore
final class ParitySparkGradeErrorTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkGradeError.line(course:"Chem", error:"Missing", notice:"  Late"), "- Chem: Missing   Late") }
    func testBoundary1() { XCTAssertEqual(SparkGradeError.line(course:"Bio", error:"Late", notice:"Work  "), "- Bio: Late Work") }
}
