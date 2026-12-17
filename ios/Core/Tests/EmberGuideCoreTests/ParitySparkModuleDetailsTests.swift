import XCTest
@testable import EmberGuideCore
final class ParitySparkModuleDetailsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkModuleDetails.details(kind:"Announcement", due:"Mon", label:nil, score:"5"), "Announcement; due Mon") }
    func testBoundary1() { XCTAssertEqual(SparkModuleDetails.details(kind:"Page", due:nil, label:"Graded", score:"3/4"), "Page; Graded 3/4") }
}
