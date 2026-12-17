import XCTest
@testable import EmberGuideCore
final class ModuleImageLabelTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleImageLabel.text(alt:nil),"[Image]")
        XCTAssertEqual(ModuleImageLabel.text(alt:"Graph"),"[Image: Graph]")
        XCTAssertEqual(ModuleImageLabel.text(alt:""),"[Image]")
    }
    func testEdgeCase() {
        let result = ModuleImageLabel.text(alt: "Flow: Chart")
        XCTAssertEqual(result, "[Image: Flow: Chart]")
        XCTAssertTrue(result.hasPrefix("[Image:"))
        XCTAssertTrue(result.hasSuffix("]"))
    }
}
