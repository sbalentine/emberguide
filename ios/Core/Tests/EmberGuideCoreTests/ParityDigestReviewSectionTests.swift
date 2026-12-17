import XCTest
@testable import EmberGuideCore
final class ParityDigestReviewSectionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DigestReviewSection.lines(rows:[("Math 101", "https://school/1"), ("Art", nil)]), ["", "UNREVIEWED GRADES", "Grades below 70% stay on this list until reviewed on the EmberGuide dashboard.", "Math 101", "  https://school/1", "Art"]) }
    func testBoundary1() { XCTAssertEqual(DigestReviewSection.lines(rows:[("History", ""), ("Science", nil)]), ["", "UNREVIEWED GRADES", "Grades below 70% stay on this list until reviewed on the EmberGuide dashboard.", "History", "  ", "Science"]) }
}
