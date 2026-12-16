import XCTest
@testable import EmberGuideCore
final class ParitySparkSnapshotClockTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkSnapshotClock.line(today:"Wed", updated:"12:00 AM"), "Today is Wed. Canvas data last refreshed 12:00 AM.") }
    func testBoundary1() { XCTAssertEqual(SparkSnapshotClock.line(today:"Sat", updated:"07:05 AM"), "Today is Sat. Canvas data last refreshed 07:05 AM.") }
}
