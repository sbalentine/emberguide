import XCTest
@testable import EmberGuideCore
final class ManualCourseTransactionTests: XCTestCase {
    func testContract() {
        XCTAssertNil(ManualCourseTransaction.apply(courses:["a":"Art"],used:["a"],action:"delete_course",id:"a",name:""))
        XCTAssertEqual(ManualCourseTransaction.apply(courses:[:],used:[],action:"create_course",id:"b",name:"PE"),["b":"PE"])
    }
    func testEdgeCase() {
    let result = ManualCourseTransaction.apply(courses: ["a": "Art", "b": "PE"], used: ["b"], action: "delete_course", id: "a", name: "")
    XCTAssertEqual(result, ["b": "PE"])
    XCTAssertNil(ManualCourseTransaction.apply(courses: ["a": "Art"], used: [], action: "update_course", id: "z", name: "Math"))
}
}
