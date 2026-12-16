import XCTest
@testable import EmberGuideCore
final class ParityCanvasEditSourcesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CanvasEditSources.flatten(grades: [], submissions: [[], ["a"], [], ["b"]], missing: ["c"], upcoming: []), ["a", "b", "c"]) }
    func testBoundary1() { XCTAssertEqual(CanvasEditSources.flatten(grades: ["a"], submissions: [], missing: ["b"], upcoming: ["a", "b"]), ["a", "b", "a", "b"]) }
}
