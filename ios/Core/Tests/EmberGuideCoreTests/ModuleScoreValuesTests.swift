import XCTest
@testable import EmberGuideCore
final class ModuleScoreValuesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleScoreValues.values(true,2,4,0,nil),[0,4])
        XCTAssertNil(ModuleScoreValues.values(false,1,2,3,4))
        XCTAssertNil(ModuleScoreValues.values(true,nil,5,nil,3))
        XCTAssertEqual(ModuleScoreValues.values(true,4,nil,nil,nil),[4,nil])
    }
    func testEdgeCase() {
    XCTAssertEqual(ModuleScoreValues.values(true, 3, 5, nil, 9), [3, 9])
    XCTAssertNil(ModuleScoreValues.values(true, nil, nil, nil, nil))
}
}
