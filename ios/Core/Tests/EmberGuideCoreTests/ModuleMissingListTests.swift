import XCTest
@testable import EmberGuideCore
final class ModuleMissingListTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleMissingList.ids(rows:[(3,"missing"),(4,nil),(3,"missing")]),[3])
        XCTAssertEqual(ModuleMissingList.ids(rows:[]),[])
    }
    func testEdgeCase() {
    let rows: [(Int, String?)] = [(12, "missing"), (8, "Missing"), (12, "missing"), (3, "done")]
    XCTAssertEqual(ModuleMissingList.ids(rows: rows), [12])
    XCTAssertTrue(ModuleMissingList.ids(rows: [(4, "missing")]).contains(4))
}
}
