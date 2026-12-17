import XCTest
@testable import EmberGuideCore
final class ParityDigestRecentSectionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DigestRecentSection.lines(rows:["Algebra 2 - Unit 3: 92.5/100.0 (Mar 7)","Biology Lab: 78.0/80.0 (Mar 8)"]), ["", "GRADES POSTED IN THE LAST 7 DAYS", "Algebra 2 - Unit 3: 92.5/100.0 (Mar 7)", "Biology Lab: 78.0/80.0 (Mar 8)"]) }
    func testBoundary1() { XCTAssertEqual(DigestRecentSection.lines(rows:[""]), ["", "GRADES POSTED IN THE LAST 7 DAYS", ""]) }
}
