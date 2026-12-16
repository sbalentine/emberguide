import XCTest
@testable import EmberGuideCore
final class ParityDigestStudentHeadingTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DigestStudentHeading.lines(name:"Jo,", date:"December 31, 2025"), ["Daily Digest for Jo, for December 31, 2025",""]) }
    func testBoundary1() { XCTAssertEqual(DigestStudentHeading.lines(name:"Bobby Tables", date:"February 29, 2024"), ["Daily Digest for Bobby Tables for February 29, 2024",""]) }
}
