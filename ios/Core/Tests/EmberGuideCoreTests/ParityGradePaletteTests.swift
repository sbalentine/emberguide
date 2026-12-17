import XCTest
@testable import EmberGuideCore
final class ParityGradePaletteTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradePalette.ranks(weights:[5,4,5,3]), [0,1,0,2]) }
    func testBoundary1() { XCTAssertEqual(GradePalette.ranks(weights:[8,7,6,5,4,3,2,1]), [0,1,2,3,4,4,4,4]) }
}
