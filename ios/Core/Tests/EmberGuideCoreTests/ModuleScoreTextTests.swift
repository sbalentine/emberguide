import XCTest
@testable import EmberGuideCore
final class ModuleScoreTextTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleScoreText.text(score:"0",possible:"0"),"0/0")
        XCTAssertNil(ModuleScoreText.text(score:nil,possible:"4"))
        XCTAssertEqual(ModuleScoreText.text(score:"3",possible:nil),"3")
    }
    func testEdgeCase() {
    XCTAssertEqual(ModuleScoreText.text(score: "5", possible: "0"), "5/0")
}
}
