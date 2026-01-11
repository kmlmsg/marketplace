//
//  JSONDecoder.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 10/01/2026.
//

import Foundation

protocol JSONDecoding: Sendable {
    func decode<T>(_ type: T.Type, from data: Data) throws -> T
    where T: Decodable
}

extension JSONDecoder: JSONDecoding {}
