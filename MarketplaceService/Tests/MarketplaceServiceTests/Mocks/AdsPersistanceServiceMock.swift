//
//  AdsPersistanceServiceMock.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 11/01/2026.
//

@testable import MarketplaceService

class AdsPersistanceServiceMock: AdsPersistanceServicing, @unchecked Sendable {
    var saveReturnValue: Result<Void, any Error>!
    func save(_ ad: MarketplaceService.Ads.Ad) async throws {
        switch saveReturnValue {
        case let .success(success):
            return success
        case let .failure(failure):
            throw failure
        case .none:
            fatalError(#function + " should not be called")
        }
    }
    
    var deleteReturnValue: Result<Void, any Error>!
    func delete(_ ad: MarketplaceService.Ads.Ad) async throws {
        switch deleteReturnValue {
        case let .success(success):
            return success
        case let .failure(failure):
            throw failure
        case .none:
            fatalError(#function + " should not be called")
        }
    }
    
    var readAllReturnValue: Result<[MarketplaceService.Ads.Ad], any Error>!
    func readAll() async throws -> [MarketplaceService.Ads.Ad] {
        switch readAllReturnValue {
        case let .success(success):
            return success
        case let .failure(failure):
            throw failure
        case .none:
            fatalError(#function + " should not be called")
        }
    }
}
