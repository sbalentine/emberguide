import XCTest
@testable import EmberGuideCore
final class ParityManualDeleteImpactTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ManualDeleteImpact.affected(owner:["a0":"c1","a2":"c1","a10":"c1"], course:"c1"), ["a0","a10","a2"]) }
    func testBoundary1() { XCTAssertEqual(ManualDeleteImpact.affected(owner:["id1":"","id2":"x"], course:""), ["id1"]) }
}
