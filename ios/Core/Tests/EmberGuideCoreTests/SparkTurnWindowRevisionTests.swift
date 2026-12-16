import XCTest
@testable import EmberGuideCore
final class SparkTurnWindowRevisionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkTurnWindowRevision.indices(states:["completed","failed","completed","pending"],budget:3),[2,3])
        XCTAssertEqual(SparkTurnWindowRevision.indices(states:["completed"],budget:1),[])
    }
    func testEdgeCase() {
    XCTAssertEqual(SparkTurnWindowRevision.indices(states: ["pending", "completed"], budget: 2), [1])
    XCTAssertEqual(SparkTurnWindowRevision.indices(states: ["failed"], budget: 4), [])
    XCTAssertEqual(SparkTurnWindowRevision.indices(states: [], budget: 3), [])
}
}
