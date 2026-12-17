import XCTest
@testable import EmberGuideCore
final class GradeReplacementPreviewTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GradeReplacementPreview.percent(rows:[(4,3,5),(5,4,5)],edits:[4:0]),40)
        XCTAssertNil(GradeReplacementPreview.percent(rows:[],edits:[:]))
    }
    func testEdgeCase() {
    let result = GradeReplacementPreview.percent(rows: [(7, 1, 3), (8, 2, 3)], edits: [7: 3])
    XCTAssertEqual(result, 83.3)
}
}
