import XCTest
@testable import EmberGuideCore
final class ParityDigestRecentPaletteTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DigestRecentPalette.colors(percent:0), ["#ff7085","#251319","#6d2f3a"]) }
    func testBoundary1() { XCTAssertEqual(DigestRecentPalette.colors(percent:99.999), ["#f4f2ff","#121020","#29263d"]) }
}
