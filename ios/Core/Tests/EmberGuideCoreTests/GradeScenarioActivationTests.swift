import XCTest
@testable import EmberGuideCore
final class GradeScenarioActivationTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GradeScenarioActivation.project(current:90,active:60,newWeight:40,newPercent:50),74)
        XCTAssertEqual(GradeScenarioActivation.project(current:0,active:0,newWeight:20,newPercent:75),75)
    }
    func testEdgeCase() {
        XCTAssertNil(GradeScenarioActivation.project(current: 80, active: 0, newWeight: 0, newPercent: 65))
        XCTAssertEqual(GradeScenarioActivation.project(current: 60, active: 25, newWeight: 75, newPercent: 80), 75)
        XCTAssertEqual(GradeScenarioActivation.project(current: 33, active: 10, newWeight: 0, newPercent: 0), 33)
    }
}
