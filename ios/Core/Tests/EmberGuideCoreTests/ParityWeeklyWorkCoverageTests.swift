import XCTest
@testable import EmberGuideCore
final class ParityWeeklyWorkCoverageTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(WeeklyWorkCoverage.counts(modules:[["Discussion","Page","SubHeader","Assignment"]]), [2]) }
    func testBoundary1() { XCTAssertEqual(WeeklyWorkCoverage.counts(modules:[["SubHeader","SubHeader"],[]]), [0,0]) }
}
