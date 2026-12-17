import XCTest
@testable import EmberGuideCore
final class ParityWeightEditorValidationTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(WeightEditorValidation.valid(rows:[("  Quiz  ",100),("Lab",0)]), true) }
    func testBoundary1() { XCTAssertEqual(WeightEditorValidation.valid(rows:[("   ",50)]), false) }
}
