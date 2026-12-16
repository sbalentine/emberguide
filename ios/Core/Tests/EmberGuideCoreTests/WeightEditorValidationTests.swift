import XCTest
@testable import EmberGuideCore
final class WeightEditorValidationTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(WeightEditorValidation.valid(rows:[("Exam",60),("Lab",40)]),true)
        XCTAssertEqual(WeightEditorValidation.valid(rows:[("Exam",60),(" exam ",20)]),false)
        XCTAssertEqual(WeightEditorValidation.valid(rows:[("Lab",0)]),false)
        XCTAssertEqual(WeightEditorValidation.valid(rows:[("Lab",90),("Test",20)]),false)
        XCTAssertEqual(WeightEditorValidation.valid(rows:[("Test",50)]),true)
    }
    func testEdgeCase() {
    let longName = String(repeating: "a", count: 81)
    XCTAssertFalse(WeightEditorValidation.valid(rows: [(longName, 50)]))
    XCTAssertFalse(WeightEditorValidation.valid(rows: [("Lab", Double.nan)]))
    XCTAssertFalse(WeightEditorValidation.valid(rows: [("Lab", 60.000002), ("Test", 40)]))
    XCTAssertTrue(WeightEditorValidation.valid(rows: [("Lab", 50), ("Test", 50)]))
}
}
