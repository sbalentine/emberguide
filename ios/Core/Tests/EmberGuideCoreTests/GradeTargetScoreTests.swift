import XCTest
@testable import EmberGuideCore
final class GradeTargetScoreTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GradeTargetScore.required(earned:8,possible:10,next:10,target:90),10)
        XCTAssertEqual(GradeTargetScore.required(earned:12,possible:10,next:2,target:80),0)
    }
    func testEdgeCase() {
    let result = GradeTargetScore.required(earned: 0, possible: 0, next: 5, target: 60)
    XCTAssertEqual(result ?? -1, 3, accuracy: 1e-9)
    XCTAssertNil(GradeTargetScore.required(earned: 4, possible: 8, next: -2, target: 75))
}
}
