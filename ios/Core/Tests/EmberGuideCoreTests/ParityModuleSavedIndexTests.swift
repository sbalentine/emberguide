import XCTest
@testable import EmberGuideCore
final class ParityModuleSavedIndexTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleSavedIndex.map(items:[("k",""),("k",nil)]), ["k":""]) }
    func testBoundary1() { XCTAssertEqual(ModuleSavedIndex.map(items:[]), [:]) }
}
