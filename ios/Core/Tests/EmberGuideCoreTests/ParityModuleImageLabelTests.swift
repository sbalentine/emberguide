import XCTest
@testable import EmberGuideCore
final class ParityModuleImageLabelTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleImageLabel.text(alt:"42"), "[Image: 42]") }
    func testBoundary1() { XCTAssertEqual(ModuleImageLabel.text(alt:"Fig. 1."), "[Image: Fig. 1.]") }
}
