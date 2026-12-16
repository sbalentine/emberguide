import XCTest
@testable import EmberGuideCore
final class ParityDigestWorkSectionsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DigestWorkSections.lines(missing:["a","a"], today:["b"], tomorrow:[]), ["", "MISSING WORK", "a", "a", "", "DUE TODAY", "b", "", "DUE TOMORROW", "Nothing due."]) }
    func testBoundary1() { XCTAssertEqual(DigestWorkSections.lines(missing:[], today:["b","c"], tomorrow:[]), ["", "MISSING WORK", "No missing work.", "", "DUE TODAY", "b", "c", "", "DUE TOMORROW", "Nothing due."]) }
}
