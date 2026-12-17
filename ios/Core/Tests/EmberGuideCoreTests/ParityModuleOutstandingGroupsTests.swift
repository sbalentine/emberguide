import XCTest
@testable import EmberGuideCore
final class ParityModuleOutstandingGroupsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleOutstandingGroups.counts(groups:[["done","late"],[],[nil]]), [0,0,1]) }
    func testBoundary1() { XCTAssertEqual(ModuleOutstandingGroups.counts(groups:[["graded","missing"],["done"],[nil,"late"]]), [2,0,1]) }
}
