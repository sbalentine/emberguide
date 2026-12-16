import XCTest
@testable import EmberGuideCore
final class ModuleGradeProjectionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleGradeProjection.pair(graded:true,score:4,points:10,overrideScore:0,overridePoints:nil),[0,10])
        XCTAssertNil(ModuleGradeProjection.pair(graded:false,score:4,points:4,overrideScore:nil,overridePoints:nil))
    }
    func testEdgeCase() {
    XCTAssertNil(ModuleGradeProjection.pair(graded: true, score: nil, points: 10, overrideScore: nil, overridePoints: 5))
}
}
