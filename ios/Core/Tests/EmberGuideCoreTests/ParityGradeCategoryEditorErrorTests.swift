import XCTest
@testable import EmberGuideCore
final class ParityGradeCategoryEditorErrorTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradeCategoryEditorError.message(mode:"points", parseOK:true, selectionOK:true, valid:false), "Use unique category names (1-80 characters) and weights from 0 to 100 totaling at most 100. Weighted grading needs a positive weight.") }
    func testBoundary1() { XCTAssertNil(GradeCategoryEditorError.message(mode:"weighted", parseOK:true, selectionOK:true, valid:true)) }
}
