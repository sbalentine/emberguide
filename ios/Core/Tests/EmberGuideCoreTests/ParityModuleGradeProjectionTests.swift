import XCTest
@testable import EmberGuideCore
final class ParityModuleGradeProjectionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleGradeProjection.pair(graded:true, score:0, points:0, overrideScore:nil, overridePoints:0), [0, 0]) }
    func testBoundary1() { XCTAssertNil(ModuleGradeProjection.pair(graded:true, score:nil, points:10, overrideScore:nil, overridePoints:nil)) }
}
