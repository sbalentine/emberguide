import XCTest
@testable import EmberGuideCore
final class SparkContextVisibilityTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkContextVisibility.include(student:"",visible:["a"],notes:["b":"X"]),false)
        XCTAssertEqual(SparkContextVisibility.include(student:"",visible:["a"],notes:["a":"X"]),true)
        XCTAssertEqual(SparkContextVisibility.include(student:"X",visible:[],notes:[:]),true)
    }
    func testEdgeCase() {
    let blankNote = SparkContextVisibility.include(student: "", visible: ["a"], notes: ["a": ""])
    XCTAssertFalse(blankNote)
    let hiddenNote = SparkContextVisibility.include(student: "", visible: ["b"], notes: ["a": "X"])
    XCTAssertFalse(hiddenNote)
}
}
