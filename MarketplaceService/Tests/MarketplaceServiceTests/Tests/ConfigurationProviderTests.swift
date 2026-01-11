//
//  ConfigurationProviderTests.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 11/01/2026.
//

import Foundation
import Testing

@testable import MarketplaceService

struct ConfigurationProviderTests {
    @Suite struct Success {
        private let sut: ConfigurationProviding = ConfigurationProvider()

        @Test func testCurrentConfiguration() async throws {
            let url = URL(string: "https://example.com")!
            let configuration = Configuration(baseURL: url)

            await sut.setCurrent(configuration)

            try await #expect(sut.getCurrent() == configuration)
        }
    }
}
