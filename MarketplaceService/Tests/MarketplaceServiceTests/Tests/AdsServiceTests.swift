//
//  AdsServiceTests.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 11/01/2026.
//

import Foundation
import Testing

@testable import MarketplaceService

struct AdsServiceTests {
    @Suite struct Success {
        private let urlServiceMock: URLServiceMock
        private let adsPersistanceServiceMock: AdsPersistanceServiceMock
        private let adsMapperMock: AdsMappingMock
        private let sut: AdsServicing

        init() {
            urlServiceMock = URLServiceMock()
            adsPersistanceServiceMock = AdsPersistanceServiceMock()
            adsMapperMock = AdsMappingMock()
            sut = AdsService(
                service: urlServiceMock,
                adsPersistanceService: adsPersistanceServiceMock,
                adsMapper: adsMapperMock
            )
        }

        @Test
        func adsAreFetchedFromRemote() async throws {
            let mockDto = AdsDTO(hasConsent: true,
                             isPersonal: true,
                             items: [],
                             size: 50,
                             version: "remote")
            
            let mockAds = Ads(ads: [], origin: .remote)
            
            urlServiceMock.requestReturnValue = .success(mockDto)
            adsPersistanceServiceMock.readAllReturnValue = .success([])
            adsMapperMock.mapReturnValue = mockAds
            
            let preferences = AdsPreferences(sortingStrategy: .dateDescending, appliedFilters: [])
            
            let ads = try await sut.fetchAds(preferences)

            #expect(adsMapperMock.dtoValue == mockDto)
            #expect(ads == mockAds)
        }

        @Test
        func adsAreFetchedFromLocal() async throws {
            let mockAds = Ads(ads: [], origin: .local)
            
            urlServiceMock.requestReturnValue = .failure(ErrorMock())
            adsPersistanceServiceMock.readAllReturnValue = .success([])
            adsMapperMock.mapReturnValue = mockAds
            
            let preferences = AdsPreferences(sortingStrategy: .dateDescending, appliedFilters: [])
            
            let ads = try await sut.fetchAds(preferences)

            #expect(adsMapperMock.dtoValue == nil)
            #expect(ads == mockAds)
        }

    }
}
