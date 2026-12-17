import XCTest
@testable import EmberGuideCore
final class DigestScheduleSectionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestScheduleSection.lines(events:[]),["","UPCOMING SCHEDULE CHANGES","No important dates in the next 30 days."])
        XCTAssertEqual(DigestScheduleSection.lines(events:[("A","Mon","Tue",true),("B","Wed","Wed",false)]),["","UPCOMING SCHEDULE CHANGES","A - Mon through Tue","B - Wed"])
    }
    func testEdgeCase() {
    let events = [("Kickoff", "Monday", "Monday", false), ("Retro", "Tuesday", "Thursday", true)]
    let result = DigestScheduleSection.lines(events: events)
    XCTAssertEqual(result.count, 4)
    XCTAssertEqual(result[2], "Kickoff - Monday")
    XCTAssertEqual(result[3], "Retro - Tuesday through Thursday")
}
}
