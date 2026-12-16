import XCTest
@testable import EmberGuideCore
final class DigestOverviewSourceTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestOverviewSource.label(generated:nil,updated:"Mon"),"Prepared unknown; Canvas last refreshed Mon. Check the current details below.")
        XCTAssertEqual(DigestOverviewSource.label(generated:"Tue",updated:nil),"Prepared Tue; Canvas last refreshed unknown. Check the current details below.")
    }
    func testEdgeCase() {
    XCTAssertEqual(
        DigestOverviewSource.label(generated: nil, updated: nil),
        "Prepared unknown; Canvas last refreshed unknown. Check the current details below."
    )
    XCTAssertEqual(
        DigestOverviewSource.label(generated: "   ", updated: "Fri 09:30"),
        "Prepared unknown; Canvas last refreshed Fri 09:30. Check the current details below."
    )
}
}
