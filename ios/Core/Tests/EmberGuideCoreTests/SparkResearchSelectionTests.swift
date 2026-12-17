import XCTest
@testable import EmberGuideCore
final class SparkResearchSelectionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkResearchSelection.indices(turns:[("completed",true),("pending",true),("completed",true),("completed",true),("completed",true)]),[2,3,4])
        XCTAssertEqual(SparkResearchSelection.indices(turns:[("completed",false)]),[])
    }
    func testEdgeCase() {
    let turns = [("completed", true), ("pending", false), ("completed", true)]
    XCTAssertEqual(SparkResearchSelection.indices(turns: turns), [0, 2])
}
}
