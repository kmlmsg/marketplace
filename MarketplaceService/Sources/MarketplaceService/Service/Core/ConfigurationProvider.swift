//
//  ConfigurationProvider.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 10/01/2026.
//

import Foundation

public enum ConfigurationProviderError: Error {
    case notConfigured
}

public protocol ConfigurationProviding: Sendable {
    func setCurrent(_ config: Configuration) async
    func getCurrent() async throws -> Configuration
}

public actor ConfigurationProvider: ConfigurationProviding {
    @MainActor
    private static var current: Configuration?

    public init() {}

    @MainActor
    public func setCurrent(_ config: Configuration) async {
        Self.current = config
    }

    @MainActor
    public func getCurrent() async throws -> Configuration {
        guard let current = Self.current else {
            throw ConfigurationProviderError.notConfigured
        }

        return current
    }
}
