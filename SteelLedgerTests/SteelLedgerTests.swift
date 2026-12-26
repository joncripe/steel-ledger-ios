import ImageIO
import XCTest

final class SteelLedgerTests: XCTestCase {
    func testBundledGIF() throws {
        let url = try XCTUnwrap(Bundle.main.url(forResource: "hello-there", withExtension: "gif"))
        let source = try XCTUnwrap(CGImageSourceCreateWithURL(url as CFURL, nil))
        // Reduce Motion holds frame 40.
        XCTAssertGreaterThan(CGImageSourceGetCount(source), 40)
        let frame = try XCTUnwrap(CGImageSourceCreateImageAtIndex(source, 0, nil))
        XCTAssertEqual(frame.width, 480)
        XCTAssertEqual(frame.height, 240)
    }

    func testBundleSettings() {
        let bundle = Bundle.main
        XCTAssertEqual(bundle.bundleIdentifier, "app.steelledger.ios.dev")
        let name = bundle.object(forInfoDictionaryKey: "CFBundleDisplayName") as? String
        XCTAssertEqual(name, "Steel Ledger Dev")
        let encrypts = bundle.object(forInfoDictionaryKey: "ITSAppUsesNonExemptEncryption")
        XCTAssertEqual(encrypts as? Bool, false)
    }
}
