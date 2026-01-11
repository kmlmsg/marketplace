//
//  PriceAdsFilter.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 11/01/2026.
//

public struct PriceAdsFilter: AdsFiltering {
    private let range: Range<Int>

    public init(range: Range<Int>) {
        self.range = range
    }

    public func isSatisfied(_ ad: Ads.Ad) -> Bool {
        guard let price = ad.price else { return false }

        return range.contains(price)
    }
}
