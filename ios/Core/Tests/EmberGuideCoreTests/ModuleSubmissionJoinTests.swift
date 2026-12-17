import XCTest
@testable import EmberGuideCore
final class ModuleSubmissionJoinTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleSubmissionJoin.indices(ids:["b",nil,"x"],submissions:["b","b"]),[1,nil,nil])
        XCTAssertEqual(ModuleSubmissionJoin.indices(ids:["a"],submissions:[]),[nil])
    }
    func testEdgeCase() {
    let joined = ModuleSubmissionJoin.indices(ids: ["a", "b"], submissions: ["a", "b", "a", "b"])
    XCTAssertEqual(joined, [2, 3])
    XCTAssertEqual(ModuleSubmissionJoin.indices(ids: [nil], submissions: ["a"]), [nil])
    XCTAssertEqual(ModuleSubmissionJoin.indices(ids: [], submissions: ["a"]), [])
}
}
