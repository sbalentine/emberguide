import XCTest
@testable import EmberGuideCore
final class ParityGradeScenarioActivationTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradeScenarioActivation.project(current:82.3, active:35, newWeight:65, newPercent:91.4), 88.2) }
    func testBoundary1() { XCTAssertEqual(GradeScenarioActivation.project(current:93.33, active:30, newWeight:70, newPercent:86.67), 88.7) }
}
