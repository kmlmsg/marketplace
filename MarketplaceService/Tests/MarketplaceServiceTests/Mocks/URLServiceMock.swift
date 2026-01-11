//
//  URLServiceMock.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 11/01/2026.
//

@testable import MarketplaceService

class URLServiceMock: URLServicing, @unchecked Sendable {
    var requestReturnValue: Result<Any, any Error>!
    func request<T>(of type: MarketplaceService.RequestType, method: MarketplaceService.HTTPMethod) async throws -> T where T : Decodable {
        switch requestReturnValue {
        case .success(let success):
            return success as! T
        case .failure(let failure):
            throw failure
        case .none:
            fatalError(#function + " should not be called")
        }
    }
}
