import XCTest
@testable import EmberGuideCore
final class ParityWeightEditorUnassignedTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(WeightEditorUnassigned.keys(graded:["b-1","a-1","b-2"], mapping:["a-1":"cat-1","b-1":"cat-2","b-2":"cat-3"], ids:["cat-1","cat-2"]), ["b-2"]) }
    func testBoundary1() { XCTAssertEqual(WeightEditorUnassigned.keys(graded:["x-2","x-1"], mapping:["x-1":"cat-9"], ids:["cat-9"]), ["x-2"]) }
}
