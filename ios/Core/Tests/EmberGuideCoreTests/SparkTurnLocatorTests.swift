import XCTest
@testable import EmberGuideCore
final class SparkTurnLocatorTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkTurnLocator.index(ids:["b","a","a"],target:"a"),1)
        XCTAssertNil(SparkTurnLocator.index(ids:["b"],target:"x"))
    }
    func testEdgeCase() {
    XCTAssertEqual(SparkTurnLocator.index(ids: ["a", "b", "a"], target: "a"), 0)
    XCTAssertNil(SparkTurnLocator.index(ids: [], target: "a"))
}
}
