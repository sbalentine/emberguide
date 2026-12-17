import XCTest
@testable import EmberGuideCore
final class ParityModuleTomorrowTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleTomorrow.include(1, status:"LATE"), true) }
    func testBoundary1() { XCTAssertEqual(ModuleTomorrow.include(nil, status:nil), false) }
}
