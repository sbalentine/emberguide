import XCTest
@testable import EmberGuideCore
final class SparkPreferenceShapeTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkPreferenceShape.valid(types:[:]),true)
        XCTAssertEqual(SparkPreferenceShape.valid(types:["auto_classify_grades":"string"]),false)
        XCTAssertEqual(SparkPreferenceShape.valid(types:["model":"string","course_context":"object"]),true)
        XCTAssertEqual(SparkPreferenceShape.valid(types:["extra":"bool"]),false)
    }
    func testEdgeCase() {
    // An empty token is never a valid type name for a supported key.
    XCTAssertEqual(SparkPreferenceShape.valid(types: ["model": ""]), false)
    // Token matching is exact, so a differently cased token is rejected.
    XCTAssertEqual(SparkPreferenceShape.valid(types: ["model": "String"]), false)
    // A supported key combined with an unsupported key is rejected.
    XCTAssertEqual(SparkPreferenceShape.valid(types: ["model": "string", "notes": "string"]), false)
    // Every supported key carrying its declared token is accepted.
    XCTAssertEqual(SparkPreferenceShape.valid(types: [
        "model": "string",
        "student_context": "string",
        "course_context": "object",
        "auto_classify_grades": "bool"
    ]), true)
    // Omitting keys entirely stays valid.
    XCTAssertEqual(SparkPreferenceShape.valid(types: ["course_context": "object"]), true)
}
}
