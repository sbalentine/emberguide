import XCTest
@testable import EmberGuideCore
final class ParityCategoryEditsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CategoryEdits.merged(["a":"quiz","b":"essay"], updates: ["a":"","b":""], allowed: ["quiz"]), [:]) }
    func testBoundary1() { XCTAssertEqual(CategoryEdits.merged([:], updates: ["a":"quiz"], allowed: ["quiz","essay"]), ["a":"quiz"]) }
}
