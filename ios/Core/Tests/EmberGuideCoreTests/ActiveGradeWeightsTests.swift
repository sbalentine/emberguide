import XCTest
@testable import EmberGuideCore
final class ActiveGradeWeightsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ActiveGradeWeights.normalized(rows:[(25,2),(75,5),(50,0)]),[0.25,0.75,0])
        XCTAssertEqual(ActiveGradeWeights.normalized(rows:[(0,2),(1,0)]),[0,0])
    }
    func testBoundaries() {
        XCTAssertEqual(ActiveGradeWeights.normalized(rows:[(-1,2),(10,-1),(20,3)]),[0,0,1])
        XCTAssertEqual(ActiveGradeWeights.normalized(rows:[]),[])
    }
}
