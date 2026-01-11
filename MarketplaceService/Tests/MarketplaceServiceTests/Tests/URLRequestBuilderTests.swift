//
//  URLRequestBuilderTests.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 11/01/2026.
//

import Foundation
import Testing

@testable import MarketplaceService

struct URLRequestBuilderTests {
    @Suite struct Success {
        private var configurationProvider: ConfigurationProviderMock!
        private var sut: URLRequestBuilding!

        init() {
            configurationProvider = ConfigurationProviderMock()
            sut = URLRequestBuilder(
                configurationProvider: configurationProvider,
            )
        }

        @Test
        func requestIsBuildCorrectly() async throws {
            let url = URL(string: "https://example.com")!
            let configuration = Configuration(baseURL: url)

            configurationProvider.getCurrentReturnValue = .success(
                configuration
            )

            let request = try await sut.buildRequest(
                of: .custom("test"),
                method: .GET
            )

            #expect(
                request.url
                    == url.appending(path: RequestType.custom("test").path)
            )
            #expect(request.httpMethod == HTTPMethod.GET.rawValue)
        }
    }
}
