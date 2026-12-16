import XCTest
@testable import EmberGuideCore
final class StrongScoreBestRunTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(StrongScoreBestRun.longest(scores:[90,75,80,81,82],threshold:80),3)
        XCTAssertEqual(StrongScoreBestRun.longest(scores:[],threshold:80),0)
    }
    func testEdgeCase() {
        XCTAssertEqual(StrongScoreBestRun.longest(scores: [82, 81, 80, 79, 80, 80], threshold: 80), 3)
        XCTAssertEqual(StrongScoreBestRun.longest(scores: [79.5, 79.999], threshold: 80), 0)
    }
}
