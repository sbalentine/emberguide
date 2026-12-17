import XCTest
@testable import EmberGuideCore
final class SparkCourseNotesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkCourseNotes.notes(ids:["a","b"],names:["a":"Art"],fallback:[:],notes:["a":"Draw","b":""]),[["class":"Art","note":"Draw"]])
        XCTAssertEqual(SparkCourseNotes.notes(ids:["b"],names:[:],fallback:["b":"Bio"],notes:["b":"Lab"]),[["class":"Bio","note":"Lab"]])
    }
    func testEdgeCase() {
    let result = SparkCourseNotes.notes(ids: ["a", "b"], names: [:], fallback: [:], notes: ["a": "Hi", "b": ""])
    XCTAssertEqual(result, [["note": "Hi"]])
}
}
