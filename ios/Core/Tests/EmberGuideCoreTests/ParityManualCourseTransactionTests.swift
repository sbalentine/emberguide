import XCTest
@testable import EmberGuideCore
final class ParityManualCourseTransactionTests: XCTestCase {
    func testBoundary0() { XCTAssertNil(ManualCourseTransaction.apply(courses:["a":"Art"], used:[], action:"create_course", id:"a", name:"Math")) }
    func testBoundary1() { XCTAssertEqual(ManualCourseTransaction.apply(courses:["a":"Art","b":"PE"], used:[], action:"update_course", id:"a", name:"Math"), ["a":"Math","b":"PE"]) }
}
