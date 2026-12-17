import XCTest
@testable import EmberGuideCore
final class ParitySparkSubjectRaceTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkSubjectRace.apply(initial: "manual", current: nil), false) }
    func testBoundary1() { XCTAssertEqual(SparkSubjectRace.apply(initial: "auto", current: "pending"), true) }
}
