//
//  JSONDecoderMock.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 11/01/2026.
//

import Foundation

@testable import MarketplaceService

class JSONDecoderMock: JSONDecoding, @unchecked Sendable {
    var decodeType: Any.Type?
    var decodeData: Data?
    var decodeReturnValue: Result<Any, any Error>!

    func decode<T>(_ type: T.Type, from data: Data) throws -> T where T: Decodable {
        decodeType = type
        decodeData = data

        switch decodeReturnValue {
        case let .success(success):
            guard let result = success as? T else {
                fatalError("Mock result is not of expected type \(T.self)")
            }

            return result
        case let .failure(failure):
            throw failure
        case .none:
            fatalError(#function + " should not be called")
        }
    }
}
