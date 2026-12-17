import XCTest
@testable import EmberGuideCore
final class ClassVisibilityChangeTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ClassVisibilityChange.updated(hidden:[5,2],course:3,hide:true),[2,3,5])
        XCTAssertEqual(ClassVisibilityChange.updated(hidden:[2,5,2],course:2,hide:false),[5])
        XCTAssertEqual(ClassVisibilityChange.updated(hidden:[1],course:1,hide:true),[1])
    }
    func testEdgeCase() {
        XCTAssertEqual(ClassVisibilityChange.updated(hidden: [], course: 7, hide: true), [7])
        XCTAssertEqual(ClassVisibilityChange.updated(hidden: [4, 4, 9], course: 4, hide: false), [9])
        XCTAssertEqual(ClassVisibilityChange.updated(hidden: [3], course: 8, hide: false), [3])
        XCTAssertEqual(ClassVisibilityChange.updated(hidden: [10, 1, 10], course: 10, hide: true), [1, 10])
    }
}
