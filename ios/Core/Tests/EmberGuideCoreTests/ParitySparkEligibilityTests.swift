import XCTest
@testable import EmberGuideCore
final class ParitySparkEligibilityTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkEligibility.eligible(false,"submitted",nil,true), false) }
    func testBoundary1() { XCTAssertEqual(SparkEligibility.eligible(false,nil,nil,false), true) }
}
