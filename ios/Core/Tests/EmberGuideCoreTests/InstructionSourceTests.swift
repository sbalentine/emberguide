import XCTest
@testable import EmberGuideCore
final class InstructionSourceTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(InstructionSource.text(saved:nil,nested:"",description:"x",event:"y"),"")
        XCTAssertEqual(InstructionSource.text(saved:nil,nested:nil,description:nil,event:"y"),"y")
        XCTAssertEqual(InstructionSource.text(saved:"a",nested:"b",description:nil,event:nil),"a")
    }
    func testEdgeCase() {
    XCTAssertEqual(InstructionSource.text(saved: nil, nested: "b", description: "x", event: "y"), "b")
    XCTAssertNil(InstructionSource.text(saved: nil, nested: nil, description: nil, event: nil))
}
}
