import XCTest
@testable import EmberGuideCore
final class GradeOverrideProjectionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GradeOverrideProjection.values(score:5,possible:10,edited:0,denominator:nil),[0,10,5,10])
        XCTAssertEqual(GradeOverrideProjection.values(score:4,possible:6,edited:nil,denominator:8),[4,8,4,6])
    }
    func testEdgeCase() {
    let result = GradeOverrideProjection.values(score: 9, possible: 12, edited: 3, denominator: 0)
    XCTAssertEqual(result, [3, 0, 9, 12])
}
}
