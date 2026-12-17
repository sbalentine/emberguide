import XCTest
@testable import EmberGuideCore
final class CategoryEditsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CategoryEdits.merged(["a":"old","b":"quiz"],updates:["b":"","c":"quiz"],allowed:["quiz"]),["c":"quiz"])
        XCTAssertNil(CategoryEdits.merged([:],updates:["a":"bad"],allowed:[]))
    }
    func testEdgeCase() {
    XCTAssertEqual(CategoryEdits.merged(["a": "old", "b": "quiz"], updates: ["b": "", "c": "quiz"], allowed: ["quiz"]), ["c": "quiz"])
    XCTAssertNil(CategoryEdits.merged([:], updates: ["a": "bad"], allowed: []))
    XCTAssertEqual(CategoryEdits.merged(["a": "quiz", "b": "essay"], updates: [:], allowed: ["quiz"]), ["a": "quiz"])
    XCTAssertEqual(CategoryEdits.merged(["a": "quiz"], updates: ["a": "", "b": "quiz"], allowed: ["quiz"]), ["b": "quiz"])
}
}
