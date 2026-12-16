import XCTest
@testable import EmberGuideCore
final class GradeCategoryEditorErrorTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GradeCategoryEditorError.message(mode:"other",parseOK:false,selectionOK:false,valid:false),"Choose total points or weighted categories.")
        XCTAssertEqual(GradeCategoryEditorError.message(mode:"weighted",parseOK:true,selectionOK:false,valid:false),"Select a valid assignment category.")
        XCTAssertNil(GradeCategoryEditorError.message(mode:"points",parseOK:true,selectionOK:true,valid:true))
    }
    func testEdgeCase() {
    XCTAssertEqual(
        GradeCategoryEditorError.message(mode: "weighted", parseOK: false, selectionOK: true, valid: true),
        "Each category needs a name and a numeric weight from 0 to 100."
    )
}
}
