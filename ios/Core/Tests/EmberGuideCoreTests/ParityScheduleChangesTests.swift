import XCTest
@testable import EmberGuideCore
final class ParityScheduleChangesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ScheduleChanges.indices([(0,2,"Holiday",""),(6,8,"Break",""),(3,3,"Late start","")], today:3, days:2), [2]) }
    func testBoundary1() { XCTAssertEqual(ScheduleChanges.indices([(0,5,"Breakfast",""),(0,5,"","Late Start"),(0,5,"nonstudent","")], today:0, days:0), [1,2]) }
}
