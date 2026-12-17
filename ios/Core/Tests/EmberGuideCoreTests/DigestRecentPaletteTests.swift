import XCTest
@testable import EmberGuideCore
final class DigestRecentPaletteTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestRecentPalette.colors(percent:70),["#f4f2ff","#121020","#29263d"])
        XCTAssertEqual(DigestRecentPalette.colors(percent:101),["#ffc96b","#211c14","#64502b"])
        XCTAssertEqual(DigestRecentPalette.colors(percent:69.9),["#ff7085","#251319","#6d2f3a"])
    }
    func testEdgeCase() {
    XCTAssertEqual(DigestRecentPalette.colors(percent: nil), ["#f4f2ff", "#121020", "#29263d"])
    XCTAssertEqual(DigestRecentPalette.colors(percent: 69.999), ["#ff7085", "#251319", "#6d2f3a"])
    XCTAssertEqual(DigestRecentPalette.colors(percent: 100), ["#ffc96b", "#211c14", "#64502b"])
}
}
