import XCTest
@testable import EmberGuideCore
final class ParityDigestSparkSectionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DigestSparkSection.lines(error:"Offline", bullets:[], source:"local"), ["TODAY AT A GLANCE","Spark overview based on saved school data","Offline",""]) }
    func testBoundary1() { XCTAssertEqual(DigestSparkSection.lines(error:nil, bullets:["Math", "Art", "Music"], source:"school data"), ["TODAY AT A GLANCE","Spark overview based on saved school data","- Math","- Art","- Music","school data",""]) }
}
