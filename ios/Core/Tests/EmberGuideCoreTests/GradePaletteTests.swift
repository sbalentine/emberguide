import XCTest
@testable import EmberGuideCore
final class GradePaletteTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GradePalette.ranks(weights:[10,40,40,20]),[2,0,0,1])
        XCTAssertEqual(GradePalette.ranks(weights:[1,2,3,4,5,6]),[4,4,3,2,1,0])
    }
    func testEdgeCase() {
    XCTAssertEqual(GradePalette.ranks(weights: []), [])
    XCTAssertEqual(GradePalette.ranks(weights: [2, 2, 1]), [0, 0, 1])
}
}
