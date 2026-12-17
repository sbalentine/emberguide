import XCTest
@testable import EmberGuideCore
final class ParityGradeReplacementPreviewTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradeReplacementPreview.percent(rows: [(1, 2, 3), (2, 1, 3)], edits: [2: 2]), 66.7) }
    func testBoundary1() { XCTAssertNil(GradeReplacementPreview.percent(rows: [(3, 5, 0)], edits: [:])) }
}
