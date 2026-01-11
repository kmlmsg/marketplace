//
//  ResponseParserMock.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 11/01/2026.
//

import Foundation

@testable import MarketplaceService

final class ResponseParserMock: ResponseParsing, @unchecked Sendable {
    var parseResponse: URLResponse?
    var parseReturnError: Error?
    func parse(response: URLResponse) throws {
        parseResponse = response

        if let parseReturnError = parseReturnError {
            throw parseReturnError
        }
    }
}
