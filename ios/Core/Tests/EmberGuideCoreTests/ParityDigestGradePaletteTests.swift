import XCTest
@testable import EmberGuideCore
final class ParityDigestGradePaletteTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DigestGradePalette.colors(letter:"b"), ["#9b98b2","#121020","#29263d"]) }
    func testBoundary1() { XCTAssertEqual(DigestGradePalette.colors(letter:"D"), ["#ff8a5b","#241711","#6d3825"]) }
}
