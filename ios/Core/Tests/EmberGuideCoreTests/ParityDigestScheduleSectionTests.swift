import XCTest
@testable import EmberGuideCore
final class ParityDigestScheduleSectionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DigestScheduleSection.lines(events:[("Exam Week","March 3","March 7",true)]), ["","UPCOMING SCHEDULE CHANGES","Exam Week - March 3 through March 7"]) }
    func testBoundary1() { XCTAssertEqual(DigestScheduleSection.lines(events:[("Term Start","August 24","August 24",false),("Term End","December 8","December 12",true)]), ["","UPCOMING SCHEDULE CHANGES","Term Start - August 24","Term End - December 8 through December 12"]) }
}
