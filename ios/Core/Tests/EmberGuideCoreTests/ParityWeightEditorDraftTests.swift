import XCTest
@testable import EmberGuideCore
final class ParityWeightEditorDraftTests: XCTestCase {
    func testBoundary0() { XCTAssertNil(WeightEditorDraft.parse(rows:[("f","   ","12.5")])) }
    func testBoundary1() { XCTAssertEqual(WeightEditorDraft.parse(rows:[("g","Homework","1e2")]), ["g":100.0]) }
}
