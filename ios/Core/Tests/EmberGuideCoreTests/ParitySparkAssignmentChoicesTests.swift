import XCTest
@testable import EmberGuideCore
final class ParitySparkAssignmentChoicesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkAssignmentChoices.ids(rows:[(4,false,"unsubmitted",nil,false),(5,false,"graded",nil,false),(6,false,"unsubmitted",nil,true)]), [4]) }
    func testBoundary1() { XCTAssertEqual(SparkAssignmentChoices.ids(rows:[(15,true,"unsubmitted",nil,false),(25,false,"unsubmitted",nil,false),(35,false,"unsubmitted",nil,false)]), [15,25,35]) }
}
