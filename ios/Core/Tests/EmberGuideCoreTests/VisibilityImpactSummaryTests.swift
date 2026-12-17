import XCTest
@testable import EmberGuideCore
final class VisibilityImpactSummaryTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(VisibilityImpactSummary.counts(ids:[1],assignments:[1,1,2],reviews:[2],upcoming:[1]),[2,0,1])
        XCTAssertEqual(VisibilityImpactSummary.counts(ids:[],assignments:[1],reviews:[],upcoming:[]),[0,0,0])
    }
    func testEdgeCase() {
        let result = VisibilityImpactSummary.counts(ids: [3, 3], assignments: [3, 3, 3], reviews: [], upcoming: [3, 4])
        XCTAssertEqual(result, [3, 0, 1])
    }
}
