import XCTest
@testable import EmberGuideCore
final class ParitySparkCourseNotesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkCourseNotes.notes(ids:["b","a"], names:["a":"Art","b":"Bio"], fallback:[:], notes:["a":"Draw","b":"Lab"]), [["class":"Bio","note":"Lab"],["class":"Art","note":"Draw"]]) }
    func testBoundary1() { XCTAssertEqual(SparkCourseNotes.notes(ids:["a"], names:["a":"Art"], fallback:[:], notes:[:]), []) }
}
