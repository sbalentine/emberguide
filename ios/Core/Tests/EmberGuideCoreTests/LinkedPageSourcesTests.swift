import XCTest
@testable import EmberGuideCore
final class LinkedPageSourcesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(LinkedPageSources.indices(rows:[("Page",nil,true),("Quiz",false,true),("Page",true,true)]),[0])
        XCTAssertEqual(LinkedPageSources.indices(rows:[("Page",false,false)]),[])
    }
    func testEdgeCase() {
    XCTAssertEqual(LinkedPageSources.indices(rows: [("Page", nil, true), ("Quiz", false, true), ("Page", true, true)]), [0])
    XCTAssertEqual(LinkedPageSources.indices(rows: [("Page", false, false)]), [])
    XCTAssertEqual(LinkedPageSources.indices(rows: [("Page", nil, true), ("Page", nil, true)]), [0, 1])
}
}
