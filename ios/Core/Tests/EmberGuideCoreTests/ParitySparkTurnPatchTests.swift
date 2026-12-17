import XCTest
@testable import EmberGuideCore
final class ParitySparkTurnPatchTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkTurnPatch.merge(turn:["id":"a1","note":"keep"],changes:[:],stamp:"s"), ["id": "a1", "note": "keep", "updated_at": "s"]) }
    func testBoundary1() { XCTAssertEqual(SparkTurnPatch.merge(turn:["id":"t1","updated_at":"old"],changes:["id":"t2","note":""],stamp:""), ["id": "t2", "note": "", "updated_at": ""]) }
}
