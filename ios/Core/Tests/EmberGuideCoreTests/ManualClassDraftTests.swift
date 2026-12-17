import XCTest
@testable import EmberGuideCore
final class ManualClassDraftTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ManualClassDraft.name(text:"  Physics "),"Physics")
        XCTAssertNil(ManualClassDraft.name(text:"  "))
    }
    func testEdgeCase() {
        let exact = String(repeating: "A", count: 80)
        XCTAssertEqual(ManualClassDraft.name(text: exact), exact)
        let tooLong = exact + "B"
        XCTAssertNil(ManualClassDraft.name(text: tooLong))
    }
}
