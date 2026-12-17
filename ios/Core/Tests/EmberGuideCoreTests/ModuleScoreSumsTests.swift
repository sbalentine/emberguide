import XCTest
@testable import EmberGuideCore
final class ModuleScoreSumsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleScoreSums.totals(rows:[(0,4),(nil,5),(2,3)]),[2,7])
        XCTAssertEqual(ModuleScoreSums.totals(rows:[]),[0,0])
    }
    func testEdgeCase() {
    let result = ModuleScoreSums.totals(rows: [(-3, 6), (nil, 4), (2, 0), (1, 5)])
    XCTAssertEqual(result, [-2, 11])
}
}
