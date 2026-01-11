//
//  ConfigurationProviderMock.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 11/01/2026.
//

@testable import MarketplaceService

final class ConfigurationProviderMock: ConfigurationProviding, @unchecked Sendable {
    var setCurrentConfigValue: Configuration?
    func setCurrent(_ config: Configuration) async {
        setCurrentConfigValue = config
    }

    var getCurrentReturnValue: Result<Configuration, any Error>!
    func getCurrent() async throws -> Configuration {
        switch getCurrentReturnValue {
        case let .success(success):
            return success
        case let .failure(failure):
            throw failure
        case .none:
            fatalError(#function + " should not be called")
        }
    }
}
