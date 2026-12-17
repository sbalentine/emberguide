import XCTest
@testable import EmberGuideCore
final class ParitySparkEventTextTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkEventText.line(course:nil, fallback:"Homeroom", name:"", due:"Tue", status:"Graded"), "- Homeroom:  (due Tue; Graded)") }
    func testBoundary1() { XCTAssertEqual(SparkEventText.line(course:"Sci", fallback:"Math", name:"Lab 3", due:"Mon 8am", status:""), "- Sci: Lab 3 (due Mon 8am; )") }
}
