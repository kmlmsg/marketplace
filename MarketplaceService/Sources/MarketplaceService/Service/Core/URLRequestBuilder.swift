//
//  URLRequestBuilder.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 10/01/2026.
//

import Foundation

protocol URLRequestBuilding: Sendable {
    func buildRequest(of type: RequestType, method: HTTPMethod) async throws
        -> URLRequest
}

struct URLRequestBuilder: URLRequestBuilding {
    private let configurationProvider: ConfigurationProviding

    init(
        configurationProvider: ConfigurationProviding = ConfigurationProvider(),
    ) {
        self.configurationProvider = configurationProvider
    }

    func buildRequest(of type: RequestType, method: HTTPMethod) async throws
        -> URLRequest
    {
        let configuration = try await configurationProvider.getCurrent()
        let url = configuration.baseURL.appending(path: type.path)
        var request = URLRequest(url: url)
        request.httpMethod = method.rawValue

        return request
    }
}
