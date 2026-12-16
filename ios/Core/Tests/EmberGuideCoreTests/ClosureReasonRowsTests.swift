import XCTest
@testable import EmberGuideCore
final class ClosureReasonRowsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ClosureReasonRows.labels(reasons:["Snow","Snow","Ice"],manual:false,title:nil),["Snow","Ice"])
        XCTAssertEqual(ClosureReasonRows.labels(reasons:[],manual:true,title:nil),["Manual no-school override"])
    }
    func testEdgeCase() {
    XCTAssertEqual(ClosureReasonRows.labels(reasons: ["Ice", "Fog", "Ice", "Fog", "Snow"], manual: false, title: "Ignored"), ["Ice", "Fog", "Snow"])
    XCTAssertEqual(ClosureReasonRows.labels(reasons: ["Snow"], manual: true, title: ""), [""])
    XCTAssertTrue(ClosureReasonRows.labels(reasons: [], manual: false, title: "Ignored").isEmpty)
}
}
