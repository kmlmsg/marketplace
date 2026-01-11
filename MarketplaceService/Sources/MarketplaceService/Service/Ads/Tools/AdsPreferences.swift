//
//  AdsPreferences.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 11/01/2026.
//

public struct AdsPreferences {
    public let sortingStrategy: SortingStrategy
    public let appliedFilters: [AdsFiltering]

    public init(
        sortingStrategy: SortingStrategy,
        appliedFilters: [AdsFiltering]
    ) {
        self.sortingStrategy = sortingStrategy
        self.appliedFilters = appliedFilters
    }
}
