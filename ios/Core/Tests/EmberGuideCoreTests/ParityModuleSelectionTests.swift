import XCTest
@testable import EmberGuideCore
final class ParityModuleSelectionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleSelection.keys(course: "c", modules: ["7"]), ["c-7"]) }
    func testBoundary1() { XCTAssertEqual(ModuleSelection.keys(course: "d", modules: ["1","1","2"]), ["d-1","d-1","d-2"]) }
}
