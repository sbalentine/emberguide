import XCTest
@testable import EmberGuideCore
final class ParityWeightPresetConflictTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(WeightPresetConflict.conflicts(existing:["Homework", " homework "], incoming:["Homework", "  Homework  ", "Quiz"]), [0, 1]) }
    func testBoundary1() { XCTAssertEqual(WeightPresetConflict.conflicts(existing:["Lab", "lab"], incoming:["  LAB  ", "lab", "Test"]), [0, 1]) }
}
