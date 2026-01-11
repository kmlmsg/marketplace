//
//  URLService.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 10/01/2026.
//

import Foundation

protocol URLServicing: Sendable {
    func request<T>(
        of type: RequestType,
        method: HTTPMethod
    ) async throws -> T
    where T: Decodable
}

struct URLService: URLServicing {
    private let session: URLSessioning
    private let builder: URLRequestBuilding
    private let decoder: JSONDecoding
    private let parser: ResponseParsing

    init(
        session: URLSessioning = URLSession.shared,
        builder: URLRequestBuilding = URLRequestBuilder(),
        decoder: JSONDecoding = JSONDecoder(),
        parser: ResponseParsing = ResponseParser()
    ) {
        self.session = session
        self.builder = builder
        self.decoder = decoder
        self.parser = parser
    }

    func request<T>(
        of type: RequestType,
        method: HTTPMethod
    ) async throws -> T
    where T: Decodable {
        let request = try await builder.buildRequest(of: type, method: method)
        let (data, response) = try await session.data(for: request)

        try parser.parse(response: response)

        return try decoder.decode(T.self, from: data)
    }
}
