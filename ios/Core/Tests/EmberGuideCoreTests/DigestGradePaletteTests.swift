import XCTest
@testable import EmberGuideCore
final class DigestGradePaletteTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestGradePalette.colors(letter:"A-"),["#4fd6a0","#11221f","#285746"])
        XCTAssertEqual(DigestGradePalette.colors(letter:nil),["#9b98b2","#121020","#29263d"])
    }
    func testEdgeCase() {
    XCTAssertEqual(DigestGradePalette.colors(letter: ""), ["#9b98b2", "#121020", "#29263d"])
}
}
