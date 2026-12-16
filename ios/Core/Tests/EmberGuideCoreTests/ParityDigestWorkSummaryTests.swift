import XCTest
@testable import EmberGuideCore
final class ParityDigestWorkSummaryTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DigestWorkSummary.line(name:"A", course:"B", date:"Mon", time:"9 AM", url:""), "A - B - Mon at 9 AM\n  ") }
    func testBoundary1() { XCTAssertEqual(DigestWorkSummary.line(name:"Z", course:"Q", date:"Sun", time:"12 AM", url:nil), "Z - Q - Sun at 12 AM") }
}
