import XCTest
@testable import EmberGuideCore
final class ParityModuleRefreshTimesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleRefreshTimes.merge(visible:["a","b","c"], success:["b"], prior:["a":2,"c":8], now:12), ["a":2,"b":12,"c":8]) }
    func testBoundary1() { XCTAssertEqual(ModuleRefreshTimes.merge(visible:["only"], success:["only"], prior:[:], now:0), ["only":0]) }
}
