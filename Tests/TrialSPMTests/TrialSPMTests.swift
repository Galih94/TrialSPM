import XCTest
@testable import TrialSPM

final class TrialSPMTests: XCTestCase {
    func testSHA256() {
        let hash = TrialSPM.sha256("hello")
        XCTAssertEqual(hash, "2cf24dba5fb0a30e26e83b2ac5b9e29e1b161e5c1fa7425e73043362938b9824")
    }
    
    func testGenerateToken() {
        let token = TrialSPM.generateToken()
        XCTAssertEqual(token.count, 32)
    }
    
    func testHMAC() {
        let hmac = TrialSPM.hmacSHA256(message: "data", key: "secret")
        XCTAssertEqual(hmac.count, 64) // SHA256 hex string length
    }
}
