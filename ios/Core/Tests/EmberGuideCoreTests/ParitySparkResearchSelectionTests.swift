import XCTest
@testable import EmberGuideCore
final class ParitySparkResearchSelectionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkResearchSelection.indices(turns:[]), []) }
    func testBoundary1() { XCTAssertEqual(SparkResearchSelection.indices(turns:[("completed",true),("completed",false),("completed",true),("completed",true)]), [0,2,3]) }
}
