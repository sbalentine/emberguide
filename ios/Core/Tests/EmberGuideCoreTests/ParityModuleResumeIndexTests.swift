import XCTest
@testable import EmberGuideCore
final class ParityModuleResumeIndexTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleResumeIndex.first(statuses:["missing","done"]), 0) }
    func testBoundary1() { XCTAssertNil(ModuleResumeIndex.first(statuses:["done","late","done"])) }
}
