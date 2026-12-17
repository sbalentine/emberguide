import XCTest
@testable import EmberGuideCore
final class ParitySparkMessagesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkMessages.clean([("user","m1"),("assistant","m2"),("user","m3"),("assistant","m4"),("user","m5"),("assistant","m6"),("user","m7"),("assistant","m8"),("user","m9"),("assistant","m10"),("user","m11"),("assistant","m12"),("user","m13")]), [["role":"user","content":"m3"],["role":"assistant","content":"m4"],["role":"user","content":"m5"],["role":"assistant","content":"m6"],["role":"user","content":"m7"],["role":"assistant","content":"m8"],["role":"user","content":"m9"],["role":"assistant","content":"m10"],["role":"user","content":"m11"],["role":"assistant","content":"m12"],["role":"user","content":"m13"]]) }
    func testBoundary1() { XCTAssertEqual(SparkMessages.clean([("user","  hi  "),("assistant","   ")]), [["role":"user","content":"hi"]]) }
}
