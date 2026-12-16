import XCTest
@testable import EmberGuideCore
final class ExcludedDayReasonsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ExcludedDayReasons.labels(manual:true,label:nil,reasons:["A"]),["Manual no-school override"])
        XCTAssertEqual(ExcludedDayReasons.labels(manual:false,label:nil,reasons:["B","A","B"]),["B","A"])
    }
    func testEdgeCase() {
    XCTAssertEqual(ExcludedDayReasons.labels(manual: true, label: "Holiday", reasons: ["A", "B"]), ["Holiday"])
    XCTAssertEqual(ExcludedDayReasons.labels(manual: false, label: "Ignored", reasons: ["C", "C", "D", "C"]), ["C", "D"])
    XCTAssertEqual(ExcludedDayReasons.labels(manual: false, label: nil, reasons: []), [])
}
}
