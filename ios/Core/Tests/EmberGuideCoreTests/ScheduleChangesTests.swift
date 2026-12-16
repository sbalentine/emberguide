import XCTest
@testable import EmberGuideCore

final class ScheduleChangesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ScheduleChanges.indices([(0,2,"Concert","early dismissal"),(2,3,"Breakfast",""),(8,9,"Late Start","")],today:1,days:7),[0,2])
        XCTAssertEqual(ScheduleChanges.indices([(0,0,"No school",""),(9,10,"Recess","")],today:1,days:7),[])
    }

    func testEdgeCase() {
        XCTAssertEqual(ScheduleChanges.indices([(1,1,"breakfast",""),(1,1,"STAFF DEVELOPMENT","")],today:1,days:0),[1])
    }
}
