import XCTest
@testable import EmberGuideCore
final class DigestGradeSummaryTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestGradeSummary.line(name:"A",percent:90,letter:"A-",notice:"Wait",error:nil),"A: 90% (A-) [Wait]")
        XCTAssertEqual(DigestGradeSummary.line(name:"B",percent:0,letter:"F",notice:nil,error:"Pending"),"B: Pending")
    }
    func testEdgeCase() {
    XCTAssertEqual(DigestGradeSummary.line(name: "C", percent: 73, letter: "C", notice: nil, error: nil), "C: 73% (C)")
}
}
