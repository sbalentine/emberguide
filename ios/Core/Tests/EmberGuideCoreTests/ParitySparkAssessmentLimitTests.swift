import XCTest
@testable import EmberGuideCore
final class ParitySparkAssessmentLimitTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkAssessmentLimit.indices(rows:[("A","alpha"),("A","alpha"),("A","beta"),("A","gamma"),("A","delta"),("A","eps"),("A","zeta"),("A","eta")]), [0,2,3,4,5,6]) }
    func testBoundary1() { XCTAssertEqual(SparkAssessmentLimit.indices(rows:[("B","shared"),("A","shared"),("B","shared"),("A","other")]), [0,1,3]) }
}
