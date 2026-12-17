import XCTest
@testable import EmberGuideCore
final class DailyOverviewGateTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DailyOverviewGate.error(enabled:false,busy:true),"Enable Include Spark overview before generating it.")
        XCTAssertEqual(DailyOverviewGate.error(enabled:true,busy:true),"An overview is already being generated. Wait for it to finish before trying again.")
        XCTAssertNil(DailyOverviewGate.error(enabled:true,busy:false))
    }
    func testEdgeCase() {
    // When both disabled and busy, the enabled gate takes precedence (order matters).
    XCTAssertEqual(
        DailyOverviewGate.error(enabled: false, busy: true),
        "Enable Include Spark overview before generating it."
    )
}
}
