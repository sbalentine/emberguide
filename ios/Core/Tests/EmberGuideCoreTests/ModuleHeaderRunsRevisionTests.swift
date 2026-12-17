import XCTest
@testable import EmberGuideCore
final class ModuleHeaderRunsRevisionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleHeaderRunsRevision.runs(headers:[false,true,true,false,false,true,false]),[[0],[3,4],[6]])
        XCTAssertEqual(ModuleHeaderRunsRevision.runs(headers:[true,true]),[])
    }
    func testEdgeCase() {
    XCTAssertEqual(ModuleHeaderRunsRevision.runs(headers: [false, false, false]), [[0, 1, 2]])
    XCTAssertEqual(ModuleHeaderRunsRevision.runs(headers: [true, true, true]), [])
    XCTAssertEqual(ModuleHeaderRunsRevision.runs(headers: [true, false, true, false, false]), [[1], [3, 4]])
}
}
