//
//  FavouriteAdsFilter.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 11/01/2026.
//

public struct FavouriteAdsFilter: AdsFiltering {
    public init() {}

    public func isSatisfied(_ ad: Ads.Ad) -> Bool {
        ad.isFavorite
    }
}
