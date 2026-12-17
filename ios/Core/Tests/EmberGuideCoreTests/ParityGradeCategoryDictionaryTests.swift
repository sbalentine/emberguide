import XCTest
@testable import EmberGuideCore
final class ParityGradeCategoryDictionaryTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradeCategoryDictionary.valid(mode:"weighted",rows:[("a","Quiz",0.0),("b","Lab",0.0)],assigned:[:]), false) }
    func testBoundary1() { XCTAssertEqual(GradeCategoryDictionary.valid(mode:"points",rows:[("a","Homework",0.0)],assigned:["custom-1":"a"]), true) }
}
