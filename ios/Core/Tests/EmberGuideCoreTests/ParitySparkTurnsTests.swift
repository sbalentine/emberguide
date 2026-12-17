import XCTest
@testable import EmberGuideCore
final class ParitySparkTurnsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkTurns.messages([("completed","","A")]), [["role":"user","content":""],["role":"assistant","content":"A"]]) }
    func testBoundary1() { XCTAssertEqual(SparkTurns.messages([("pending","Q1","A1"),("error","Q2","A2"),("completed","Q3","A3")]), [["role":"user","content":"Q1"],["role":"user","content":"Q3"],["role":"assistant","content":"A3"]]) }
}
