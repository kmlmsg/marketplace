//
//  DateAdsFilter.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 11/01/2026.
//

import Foundation

public struct DateAdsFilter: AdsFiltering {
    private let range: Range<Date>

    public init(range: Range<Date>) {
        self.range = range
    }

    public func isSatisfied(_ ad: Ads.Ad) -> Bool {
        guard let date = ad.date else { return false }

        return range.contains(date)
    }
}
