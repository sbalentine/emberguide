import XCTest
@testable import EmberGuideCore
final class OverrideChangedKeysTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(OverrideChangedKeys.changed(before:[3:[0,10],2:[5,10]],after:[3:[1,10]]),[3])
        XCTAssertEqual(OverrideChangedKeys.changed(before:[:],after:[:]),[])
    }
    func testEdgeCase() {
    let before: [Int: [Double]] = [5: [1.0], 6: [2.0], 8: [3.0]]
    let after: [Int: [Double]] = [5: [9.0], 7: [4.0]]
    XCTAssertEqual(OverrideChangedKeys.changed(before: before, after: after), [5])
    XCTAssertEqual(OverrideChangedKeys.changed(before: before, after: before), [])
}
}
