import XCTest
@testable import EmberGuideCore
final class ScoreThresholdTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ScoreThreshold.parse(" 60 "),60)
        XCTAssertEqual(ScoreThreshold.parse("100"),100)
        XCTAssertNil(ScoreThreshold.parse("101"))
        XCTAssertNil(ScoreThreshold.parse("79.5"))
    }
    func testEdgeCase() {
    XCTAssertNil(ScoreThreshold.parse(" 59 "))
    XCTAssertNil(ScoreThreshold.parse("60.0"))
}
}
