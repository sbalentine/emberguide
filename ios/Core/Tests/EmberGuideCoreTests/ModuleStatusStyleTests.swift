import XCTest
@testable import EmberGuideCore
final class ModuleStatusStyleTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleStatusStyle.style(label:"Turned in late"),"late")
        XCTAssertEqual(ModuleStatusStyle.style(label:"Graded"),"done")
        XCTAssertEqual(ModuleStatusStyle.style(label:"Missing"),"missing")
        XCTAssertNil(ModuleStatusStyle.style(label:nil))
    }
    func testEdgeCase() {
        XCTAssertEqual(ModuleStatusStyle.style(label: "Turned in"), "done")
        XCTAssertNil(ModuleStatusStyle.style(label: ""))
        XCTAssertNil(ModuleStatusStyle.style(label: "unsubmitted"))
    }
}
