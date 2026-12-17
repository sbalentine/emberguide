import XCTest
@testable import EmberGuideCore
final class ParityModuleScoreTextTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleScoreText.text(score:"0", possible:"4"), "0/4") }
    func testBoundary1() { XCTAssertEqual(ModuleScoreText.text(score:"12", possible:"20"), "12/20") }
}
