import XCTest
@testable import EmberGuideCore
final class SparkSubjectRaceTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkSubjectRace.apply(initial:"pending",current:"manual"),false)
        XCTAssertEqual(SparkSubjectRace.apply(initial:nil,current:"pending"),true)
        XCTAssertEqual(SparkSubjectRace.apply(initial:"ai",current:nil),false)
    }
    func testEdgeCase() {
    XCTAssertEqual(SparkSubjectRace.apply(initial: nil, current: nil), true)
    XCTAssertEqual(SparkSubjectRace.apply(initial: "manual", current: "ai"), false)
    XCTAssertEqual(SparkSubjectRace.apply(initial: "AI", current: "pending"), true)
}
}
