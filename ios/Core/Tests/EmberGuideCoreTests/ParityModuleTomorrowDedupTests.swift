import XCTest
@testable import EmberGuideCore
final class ParityModuleTomorrowDedupTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleTomorrowDedup.ids(rows:[(40,"  Gamma  "),(41,"Delta")], knownIds:[], knownNames:["gamma"]), [41]) }
    func testBoundary1() { XCTAssertEqual(ModuleTomorrowDedup.ids(rows:[(50,"Alpha"),(51,"alpha"),(52,"Beta")], knownIds:[], knownNames:[]), [50,52]) }
}
