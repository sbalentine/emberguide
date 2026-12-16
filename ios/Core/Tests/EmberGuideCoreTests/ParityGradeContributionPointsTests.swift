import XCTest
@testable import EmberGuideCore
final class ParityGradeContributionPointsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradeContributionPoints.points(earned:3, possible:2, weight:50, active:200), 37.5) }
    func testBoundary1() { XCTAssertEqual(GradeContributionPoints.points(earned:-2, possible:4, weight:30, active:60), -25.0) }
}
