//
//  URLServiceTests.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 11/01/2026.
//

import Foundation
import Testing

@testable import MarketplaceService

struct URLServiceTests {
    @Suite struct Success {
        private let session = URLSessionMock()
        private let builder = URLRequestBuilderMock()
        private let decoder = JSONDecoderMock()
        private let parser = ResponseParserMock()
        private lazy var sut = URLService(
            session: session,
            builder: builder,
            decoder: decoder,
            parser: parser
        )

        @Test mutating func testRequest() async throws {
            let url = URL(string: "https://example.com")!
            let request = URLRequest(url: url)
            let data = Data(
                repeating: UInt8.random(in: UInt8.min...UInt8.max),
                count: 100
            )
            let response = URLResponse(
                url: url,
                mimeType: nil,
                expectedContentLength: 10,
                textEncodingName: nil
            )
            let dto = AdsDTO(
                hasConsent: true,
                isPersonal: true,
                items: [],
                size: 1000,
                version: "1.0"
            )

            builder.buildRequestReturnValue = .success(request)
            session.dataReturnValue = .success((data, response))
            decoder.decodeReturnValue = .success(dto)

            let returnValue: AdsDTO = try await sut.request(
                of: .custom("custom"),
                method: .GET
            )

            #expect(returnValue == dto)
        }
    }
}
