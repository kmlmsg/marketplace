//
//  AdsMappingMock.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 11/01/2026.
//

@testable import MarketplaceService

class AdsMappingMock: AdsMapping, @unchecked Sendable {
    var dtoValue: AdsDTO!
    var originValue: Ads.Origin!
    var favouritesValue: [Ads.Ad]!
    var preferencesValue: AdsPreferences!
    var mapReturnValue: Ads!
    func map(
        _ dto: AdsDTO,
        origin: Ads.Origin,
        favourites: [Ads.Ad],
        preferences: AdsPreferences
    ) -> Ads {
        dtoValue = dto
        originValue = origin
        favouritesValue = favourites
        preferencesValue = preferences
        
        return mapReturnValue
    }
}
