import XCTest
@testable import EmberGuideCore
final class ParityGradeOverrideProjectionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradeOverrideProjection.values(score:7, possible:13, edited:nil, denominator:nil), [7,13,7,13]) }
    func testBoundary1() { XCTAssertEqual(GradeOverrideProjection.values(score:6, possible:9, edited:2.5, denominator:nil), [2.5,9,6,9]) }
}
