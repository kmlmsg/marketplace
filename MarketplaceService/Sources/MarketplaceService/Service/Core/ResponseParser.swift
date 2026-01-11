//
//  ResponseParser.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 10/01/2026.
//

import Foundation

protocol ResponseParsing: Sendable {
    func parse(response: URLResponse) throws
}

struct ResponseParser: ResponseParsing {
    init() {}

    func parse(response: URLResponse) throws {
        guard let urlResponse = response as? HTTPURLResponse else {
            throw ResponseParserError.notHTTPURLResponse
        }

        switch urlResponse.statusCode {
        case 200...299:
            return
        case 400:
            throw ResponseParserError.badRequest
        case 401:
            throw ResponseParserError.unathorized
        case 404:
            throw ResponseParserError.notFound
        case 500...599:
            throw ResponseParserError.serverError
        default:
            throw ResponseParserError.unknown
        }
    }
}
