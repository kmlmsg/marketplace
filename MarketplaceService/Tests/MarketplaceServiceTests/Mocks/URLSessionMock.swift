//
//  URLSessionMock.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 11/01/2026.
//

import Foundation

@testable import MarketplaceService

final class URLSessionMock: URLSessioning, @unchecked Sendable {
    var dataRequest: URLRequest?
    var dataReturnValue: Result<(Data, URLResponse), any Error>!
    func data(for request: URLRequest) async throws -> (Data, URLResponse) {
        dataRequest = request

        switch dataReturnValue {
        case let .success(success):
            return success
        case let .failure(failure):
            throw failure
        case .none:
            fatalError(#function + " should not be called")
        }
    }
}
