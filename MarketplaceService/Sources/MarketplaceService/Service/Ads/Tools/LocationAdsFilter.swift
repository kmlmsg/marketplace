//
//  LocationAdsFilter.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 11/01/2026.
//

public struct LocationAdsFilter: AdsFiltering {
    private let locations: Set<String>

    public init(locations: Set<String>) {
        self.locations = locations
    }

    public func isSatisfied(_ ad: Ads.Ad) -> Bool {
        locations.contains(ad.location)
    }
}
