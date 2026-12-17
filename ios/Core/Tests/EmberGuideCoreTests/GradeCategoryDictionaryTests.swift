import XCTest
@testable import EmberGuideCore
final class GradeCategoryDictionaryTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GradeCategoryDictionary.valid(mode:"weighted",rows:[("a","Quiz",50)],assigned:["canvas-1":"a"]),true)
        XCTAssertEqual(GradeCategoryDictionary.valid(mode:"weighted",rows:[("a","Quiz",50),("b"," quiz ",10)],assigned:[:]),false)
        XCTAssertEqual(GradeCategoryDictionary.valid(mode:"points",rows:[],assigned:["custom-1":"bad"]),false)
    }
    func testEdgeCase() {
    let infiniteWeight: [(String, String, Double)] = [("a", "Quiz", Double.infinity)]
    XCTAssertFalse(GradeCategoryDictionary.valid(mode: "weighted", rows: infiniteWeight, assigned: [:]))

    let overTotal: [(String, String, Double)] = [("a", "Quiz", 70), ("b", "Lab", 35)]
    XCTAssertFalse(GradeCategoryDictionary.valid(mode: "points", rows: overTotal, assigned: [:]))

    let barePrefix: [(String, String, Double)] = [("a", "Quiz", 50)]
    XCTAssertFalse(GradeCategoryDictionary.valid(mode: "points", rows: barePrefix, assigned: ["canvas-": "a"]))

    let emptyPoints: [(String, String, Double)] = []
    XCTAssertTrue(GradeCategoryDictionary.valid(mode: "points", rows: emptyPoints, assigned: [:]))
}
}
