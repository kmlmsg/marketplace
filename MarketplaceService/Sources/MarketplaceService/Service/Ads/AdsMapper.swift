//
//  AdsMapper.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 10/01/2026.
//

import Foundation
import MarketplaceUtils

protocol AdsMapping: Sendable {
    func map(
        _ dto: AdsDTO,
        origin: Ads.Origin,
        favourites: [Ads.Ad],
        preferences: AdsPreferences,
    ) -> Ads
}

struct AdsMapper: AdsMapping {
    private let formatter: DateFormatting

    init(formatter: DateFormatting) {
        self.formatter = formatter
    }

    init() {
        formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withFullDate]
        formatter.timeZone = TimeZone(secondsFromGMT: 0)
    }

    func map(
        _ dto: AdsDTO,
        origin: Ads.Origin,
        favourites: [Ads.Ad],
        preferences: AdsPreferences,
    ) -> Ads {
        let ads =
            convert(dto, favourites: favourites)
            .filter { ad in
                preferences.appliedFilters
                    .map { $0.isSatisfied(ad) }
                    .allSatisfy { $0 }
            }
            .sorted { lhs, rhs in
                switch preferences.sortingStrategy {
                case .titleAscending:
                    lhs.title < rhs.title
                case .priceAscending:
                    lhs.price ?? 0 < rhs.price ?? 0
                case .priceDescending:
                    lhs.price ?? 0 > rhs.price ?? 0
                case .dateDescending:
                    lhs.date ?? .distantPast > rhs.date ?? .distantPast
                }
            }

        return Ads(
            ads: ads,
            origin: origin
        )
    }

    private func convert(
        _ dto: AdsDTO,
        favourites: [Ads.Ad],
    ) -> [Ads.Ad] {
        dto
            .items
            .map { item in
                let isFavourite =
                    favourites
                    .map { $0.id }
                    .contains(item.id)

                let date =
                    item
                    .content
                    .flatMap { formatter.date(from: $0.published) }

                switch item.adType {
                case .car, .realEstate, .bap, .motorcycle:
                    let model = Ads.Ad.Generic(
                        id: item.id,
                        title: item.description,
                        photo: item.image.url,
                        price: item.price?.value,
                        location: item.location,
                        date: date,
                        isFavorite: isFavourite
                    )

                    return Ads.Ad.generic(model)
                case .job:
                    let model = Ads.Ad.Job(
                        id: item.id,
                        title: item.description,
                        photo: item.image.url,
                        location: item.location,
                        date: date,
                        isFavorite: isFavourite
                    )

                    return Ads.Ad.job(model)
                }
            }
    }
}
