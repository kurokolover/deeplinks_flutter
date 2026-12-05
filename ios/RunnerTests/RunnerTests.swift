import XCTest

final class RunnerTests: XCTestCase {
  func testDeclaresDeepLinkScheme() throws {
    let urlTypes = try XCTUnwrap(
      Bundle.main.object(forInfoDictionaryKey: "CFBundleURLTypes") as? [[String: Any]]
    )
    let schemes = urlTypes.flatMap { $0["CFBundleURLSchemes"] as? [String] ?? [] }
    XCTAssertTrue(schemes.contains("flutterdemo"))
  }
}
