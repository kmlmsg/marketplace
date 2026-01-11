//
//  ResponseParserError.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 10/01/2026.
//

import Foundation

enum ResponseParserError: Error {
    case notHTTPURLResponse
    case badRequest
    case unathorized
    case notFound
    case serverError
    case unknown
}
