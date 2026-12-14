import XCTest
import IMVideoKit

final class ResourceTests: XCTestCase {
    func testLicenseFileIsInTheResourceBundle() {
        XCTAssertTrue(IMVideoKit.shared.isLicenseFilePresent)
    }
}
