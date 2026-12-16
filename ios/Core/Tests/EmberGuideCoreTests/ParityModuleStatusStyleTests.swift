import XCTest
@testable import EmberGuideCore
final class ParityModuleStatusStyleTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleStatusStyle.style(label:"Excused"), "done") }
    func testBoundary1() { XCTAssertNil(ModuleStatusStyle.style(label:"pending_review")) }
}
