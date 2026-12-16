import XCTest
@testable import EmberGuideCore
final class SparkSnapshotClockTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkSnapshotClock.line(today:"Mon",updated:nil),"Today is Mon. Canvas data last refreshed unknown.")
        XCTAssertEqual(SparkSnapshotClock.line(today:"Tue",updated:"9 AM"),"Today is Tue. Canvas data last refreshed 9 AM.")
    }
    func testEdgeCase() {
    XCTAssertEqual(SparkSnapshotClock.line(today: "Fri", updated: "8:15 PM"), "Today is Fri. Canvas data last refreshed 8:15 PM.")
}
}
