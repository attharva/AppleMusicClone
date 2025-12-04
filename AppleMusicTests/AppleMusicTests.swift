//
//  AppleMusicTests.swift
//  AppleMusicTests
//
//  Created by Atharva Kulkarni on 27/08/25.
//

import XCTest
@testable import AppleMusic

final class NetworkServiceBasicBoolXCTests: XCTestCase {

    override func tearDown() {
        URLProtocolStub.stub = nil
        super.tearDown()
    }

    private func makeSession() -> URLSession {
        let config = URLSessionConfiguration.ephemeral
        config.protocolClasses = [URLProtocolStub.self]
        return URLSession(configuration: config)
    }

    /// Helper: returns true if the request succeeds (200 + decodes), false otherwise.
    private func requestSucceeded() async -> Bool {
        let session = makeSession()
        let sut = NetworkService(session: session)
        do {
            _ = try await sut.request(
                Endpoint<AlbumsFeedResponse>(url: URL(string: "https://example.com")!)
            )
            return true
        } catch {
            return false
        }
    }

    /// 1) Success path → should be true
    func test_returnsTrue_on200() async {
     
        let json = """
        { "feed": { "results": [
            { "id":"1", "name":"Test Album", "artistName":"Tester",
              "artworkUrl100":"https://is4-ssl.mzstatic.com/image/thumb/Music/v4/100x100bb.jpg" }
        ] } }
        """.data(using: .utf8)!

        let ok = HTTPURLResponse(
            url: URL(string: "https://example.com")!,
            statusCode: 200,
            httpVersion: nil,
            headerFields: nil
        )!

        URLProtocolStub.stub = (data: json, response: ok, error: nil)

        let succeeded = await requestSucceeded()
        XCTAssertTrue(succeeded)
    }

    /// 2) Non-200 path → should be false
    func test_returnsFalse_onNon200() async {
        let bad = HTTPURLResponse(
            url: URL(string: "https://example.com")!,
            statusCode: 503,
            httpVersion: nil,
            headerFields: nil
        )!

        URLProtocolStub.stub = (data: Data(), response: bad, error: nil)

        let succeeded = await requestSucceeded()
        XCTAssertFalse(succeeded)
    }
}
