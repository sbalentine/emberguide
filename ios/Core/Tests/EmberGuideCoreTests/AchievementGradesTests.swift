import XCTest
@testable import EmberGuideCore
final class AchievementGradesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(AchievementGrades.indices([(nil,2,false,false,0,2),(1,3,false,false,1,1),(4,nil,true,false,3,3)]),[0,1])
        XCTAssertEqual(AchievementGrades.indices([(nil,nil,false,false,1,2),(3,nil,false,true,1,1),(2,nil,false,false,0,0)]),[])
    }
    func testEdgeCase() {
    let grades: [(Int?, Int?, Bool, Bool, Double?, Double?)] = [(7, nil, false, false, 2, 4), (7, nil, false, false, 1, 4)]
    XCTAssertEqual(AchievementGrades.indices(grades), [1, 0])
}
}
