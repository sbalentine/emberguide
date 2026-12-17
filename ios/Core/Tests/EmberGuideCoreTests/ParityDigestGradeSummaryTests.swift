import XCTest
@testable import EmberGuideCore
final class ParityDigestGradeSummaryTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DigestGradeSummary.line(name:"D", percent:100, letter:"A+", notice:"Late", error:"Missing"), "D: Missing") }
    func testBoundary1() { XCTAssertEqual(DigestGradeSummary.line(name:"", percent:0, letter:"F", notice:nil, error:nil), ": 0% (F)") }
}
