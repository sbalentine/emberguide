import XCTest
@testable import EmberGuideCore
final class SparkAssessmentLimitTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkAssessmentLimit.indices(rows:[("A","x"),("A","x"),("B","x"),("A","")]),[0,2])
        XCTAssertEqual(SparkAssessmentLimit.indices(rows:[]),[])
    }
    func testEdgeCase() {
    let rows = [("A", "x y"), ("A", "x  y")]
    XCTAssertEqual(SparkAssessmentLimit.indices(rows: rows), [0])
}
}
