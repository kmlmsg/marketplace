//
//  AdsService.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 10/01/2026.
//

import Combine
import Foundation

public protocol AdsServicing: Sendable {
    func fetchAds(_ preferences: AdsPreferences)
        async throws -> Ads
    func favourite(_ ad: Ads.Ad)
        async
}

public struct AdsService: AdsServicing {
    private let service: URLServicing
    private let adsPersistanceService: AdsPersistanceServicing
    private let adsMapper: AdsMapping

    init(
        service: URLServicing,
        adsPersistanceService: AdsPersistanceServicing,
        adsMapper: AdsMapping,
    ) {
        self.service = service
        self.adsPersistanceService = adsPersistanceService
        self.adsMapper = adsMapper
    }

    public init() {
        self.service = URLService()
        self.adsPersistanceService = AdsPersistanceService()
        self.adsMapper = AdsMapper()
    }

    public func fetchAds(_ preferences: AdsPreferences)
        async throws -> Ads
    {
        do {
            return try await downloadAds(preferences)
        } catch {
            return try await Ads(
                ads: adsPersistanceService.readAll(),
                origin: .local
            )
        }
    }

    public func favourite(_ ad: Ads.Ad)
        async
    {
        let all = try? await adsPersistanceService.readAll()

        all?.contains(ad) == true
            ? try? await adsPersistanceService.delete(ad)
            : try? await adsPersistanceService.save(ad)
    }

    private func downloadAds(_ preferences: AdsPreferences)
        async throws -> Ads
    {
        let dto: AdsDTO = try await service.request(
            of: .custom(
                "baldermork/6a1bcc8f429dcdb8f9196e917e5138bd/raw/discover.json"
            ),
            method: .GET
        )
        let favourites = try await adsPersistanceService.readAll()

        return adsMapper.map(
            dto,
            origin: .remote,
            favourites: favourites,
            preferences: preferences
        )
    }
}
