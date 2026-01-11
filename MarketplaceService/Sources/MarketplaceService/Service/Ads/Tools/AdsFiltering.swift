//
//  AdsFiltering.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 11/01/2026.
//

public protocol AdsFiltering: Sendable {
    func isSatisfied(_ ad: Ads.Ad) -> Bool
}
