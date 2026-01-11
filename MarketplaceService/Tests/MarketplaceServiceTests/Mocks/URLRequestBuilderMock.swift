//
//  URLRequestBuilderMock.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 11/01/2026.
//

import Foundation

@testable import MarketplaceService

final class URLRequestBuilderMock: URLRequestBuilding, @unchecked Sendable {
    var buildRequestReturnValue: Result<URLRequest, any Error>!
    func buildRequest(of type: RequestType, method: HTTPMethod) async throws -> URLRequest {
        switch buildRequestReturnValue {
        case let .success(success):
            return success
        case let .failure(failure):
            throw failure
        case .none:
            fatalError(#function + " should not be called")
        }
    }
}
