import XCTest
@testable import EmberGuideCore
final class ParityModuleScoreValuesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleScoreValues.values(true, 5, 3, nil, 0), [5, 0]) }
    func testBoundary1() { XCTAssertEqual(ModuleScoreValues.values(true, 7, 2, nil, nil), [7, 2]) }
}
