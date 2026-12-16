import XCTest
@testable import EmberGuideCore
final class DigestWorkSectionsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestWorkSections.lines(missing:[],today:[],tomorrow:[]),["","MISSING WORK","No missing work.","","DUE TODAY","Nothing due.","","DUE TOMORROW","Nothing due."])
        XCTAssertEqual(DigestWorkSections.lines(missing:["x"],today:["y"],tomorrow:["z"]),["","MISSING WORK","x","","DUE TODAY","y","","DUE TOMORROW","z"])
    }
    func testEdgeCase() {
    let result = DigestWorkSections.lines(missing: ["a", "b"], today: [], tomorrow: ["c"])
    XCTAssertEqual(result, ["", "MISSING WORK", "a", "b", "", "DUE TODAY", "Nothing due.", "", "DUE TOMORROW", "c"])
}
}
