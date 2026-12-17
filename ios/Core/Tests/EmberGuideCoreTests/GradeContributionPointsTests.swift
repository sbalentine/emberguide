import XCTest
@testable import EmberGuideCore
final class GradeContributionPointsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GradeContributionPoints.points(earned:1,possible:4,weight:25,active:100),6.25)
        XCTAssertEqual(GradeContributionPoints.points(earned:9,possible:10,weight:60,active:60),90)
        XCTAssertNil(GradeContributionPoints.points(earned:0,possible:0,weight:1,active:1))
    }
    func testEdgeCase() {
    XCTAssertNil(GradeContributionPoints.points(earned: 4, possible: 8, weight: 0, active: 50))
    XCTAssertNil(GradeContributionPoints.points(earned: 4, possible: 8, weight: 20, active: -1))
    XCTAssertNil(GradeContributionPoints.points(earned: 4, possible: 0, weight: 20, active: 40))
    let base = GradeContributionPoints.points(earned: 3, possible: 6, weight: 30, active: 90)
    let doubled = GradeContributionPoints.points(earned: 3, possible: 6, weight: 60, active: 90)
    XCTAssertEqual(base!, 50.0 / 3.0, accuracy: 1e-12)
    XCTAssertEqual(doubled!, 100.0 / 3.0, accuracy: 1e-12)
    XCTAssertEqual(GradeContributionPoints.points(earned: 0, possible: 5, weight: 40, active: 40), 0.0)
}
}
