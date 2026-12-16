import XCTest
@testable import EmberGuideCore
final class ParitySparkPageDayTitleTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkPageDayTitle.title(page:"", item:"Homework", parsed:""), "Homework") }
    func testBoundary1() { XCTAssertEqual(SparkPageDayTitle.title(page:"", item:"Notes", parsed:"Mon"), "") }
}
