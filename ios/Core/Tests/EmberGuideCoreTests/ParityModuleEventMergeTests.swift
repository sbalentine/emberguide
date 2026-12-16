import XCTest
@testable import EmberGuideCore
final class ParityModuleEventMergeTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleEventMerge.indices([("c",nil,"Zeta")],candidates:[("c","9"," alpha "),("c","9","Beta")]), [0]) }
    func testBoundary1() { XCTAssertEqual(ModuleEventMerge.indices([],candidates:[("c",nil,"Beta"),("c","7"," beta "),("c","8","Gamma")]), [0,2]) }
}
