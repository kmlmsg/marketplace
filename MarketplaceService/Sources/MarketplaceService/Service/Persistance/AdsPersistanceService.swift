//
//  AdsPersistanceService.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 11/01/2026.
//

import Foundation
@preconcurrency import SwiftData

protocol AdsPersistanceServicing: Sendable {
    func save(_ ad: Ads.Ad) async throws
    func delete(_ ad: Ads.Ad) async throws
    func readAll() async throws -> [Ads.Ad]
}

struct AdsPersistanceService: AdsPersistanceServicing {
    private let persistentService: PersistanceServicing

    public init() {
        self.init(persistentService: PersistanceService())
    }

    init(
        persistentService: PersistanceServicing
    ) {
        self.persistentService = persistentService
    }

    func save(_ ad: Ads.Ad) async throws {
        persistentService.modelExecutor.modelContext.insert(ad.model)

        try persistentService.modelExecutor.modelContext.save()
    }

    func delete(_ ad: Ads.Ad) async throws {
        let id = ad.id
        
        let genericAdPredicate = #Predicate<_GenericAd> { ad in
            ad.id == id
        }

        try persistentService.modelExecutor.modelContext.delete(
            model: _GenericAd.self,
            where: genericAdPredicate
        )

        let jobAdPredicate = #Predicate<_JobAd> { ad in
            ad.id == id
        }

        try persistentService.modelExecutor.modelContext.delete(
            model: _JobAd.self,
            where: jobAdPredicate
        )

        
        try persistentService.modelExecutor.modelContext.save()
    }

    func readAll() async throws -> [Ads.Ad] {
        let genericAds = try persistentService.modelExecutor.modelContext.fetch(
            FetchDescriptor<_GenericAd>()
        )
        .map { Ads.Ad.generic(Ads.Ad.Generic($0)) }

        let jobAds = try persistentService.modelExecutor.modelContext.fetch(
            FetchDescriptor<_JobAd>()
        )
        .map { Ads.Ad.job(Ads.Ad.Job($0)) }

        return genericAds + jobAds
    }
}
