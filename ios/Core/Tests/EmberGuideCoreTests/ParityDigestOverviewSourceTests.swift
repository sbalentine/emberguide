import XCTest
@testable import EmberGuideCore
final class ParityDigestOverviewSourceTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DigestOverviewSource.label(generated:"", updated:"Sat 12:00"), "Prepared unknown; Canvas last refreshed Sat 12:00. Check the current details below.") }
    func testBoundary1() { XCTAssertEqual(DigestOverviewSource.label(generated:"Wed", updated:""), "Prepared Wed; Canvas last refreshed unknown. Check the current details below.") }
}
