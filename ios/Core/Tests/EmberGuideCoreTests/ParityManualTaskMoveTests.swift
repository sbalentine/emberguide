import XCTest
@testable import EmberGuideCore
final class ParityManualTaskMoveTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ManualTaskMove.move(owners:["a":"c1","b":"c2"], task:"b", to:"c1", valid:["c1","c2"]), ["a":"c1","b":"c1"]) }
    func testBoundary1() { XCTAssertNil(ManualTaskMove.move(owners:["a":"c1"], task:"a", to:"c2", valid:[])) }
}
