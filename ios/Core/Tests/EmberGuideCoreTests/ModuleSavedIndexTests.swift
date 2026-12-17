import XCTest
@testable import EmberGuideCore
final class ModuleSavedIndexTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleSavedIndex.map(items:[("x","a"),("x",nil),("y",nil)]),["x":"a"])
        XCTAssertEqual(ModuleSavedIndex.map(items:[("x","1"),("x","2")]),["x":"2"])
    }
    func testEdgeCase() {
    let result = ModuleSavedIndex.map(items: [("a", nil), ("b", "one"), ("a", "two")])
    XCTAssertEqual(result, ["a": "two", "b": "one"])
}
}
