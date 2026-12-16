import XCTest
@testable import EmberGuideCore
final class WeeklyWorkCoverageTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(WeeklyWorkCoverage.counts(modules:[["Assignment","Page"],["Page","Page","SubHeader"],[]]),[1,2,0])
        XCTAssertEqual(WeeklyWorkCoverage.counts(modules:[]),[])
    }
    func testEdgeCase() {
        XCTAssertEqual(WeeklyWorkCoverage.counts(modules: [["Quiz", "Discussion", "SubHeader", "Page"]]), [2])
    }
}
