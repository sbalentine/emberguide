import XCTest
@testable import EmberGuideCore
final class ModuleSelectionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleSelection.keys(course:"2",modules:["1","3"]),["2-1","2-3"])
        XCTAssertEqual(ModuleSelection.keys(course:"a",modules:[]),[])
    }
    func testEdgeCase() {
        let produced = ModuleSelection.keys(course: "b", modules: ["2", "10", ""])
        XCTAssertEqual(produced, ["b-2", "b-10", "b-"])
        XCTAssertEqual(produced.count, 3)
    }
}
