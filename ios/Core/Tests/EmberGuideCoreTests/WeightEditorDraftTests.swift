import XCTest
@testable import EmberGuideCore
final class WeightEditorDraftTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(WeightEditorDraft.parse(rows:[("a","Lab"," 32.5 "),("b","","")]),["a":32.5])
        XCTAssertNil(WeightEditorDraft.parse(rows:[("x","Test","")] ))
        XCTAssertNil(WeightEditorDraft.parse(rows:[("a","Exam","-1")]))
    }
    func testEdgeCase() {
    let parsed = WeightEditorDraft.parse(rows: [("c", "Final", " 100 "), ("d", "Quiz", "0")])
    XCTAssertEqual(parsed?["c"], 100.0)
    XCTAssertEqual(parsed?["d"], 0.0)
    XCTAssertNil(WeightEditorDraft.parse(rows: [("e", "Exam", "100.5")]))
}
}
