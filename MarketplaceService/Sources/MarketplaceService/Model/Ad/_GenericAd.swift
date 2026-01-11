//
//  _GenericAd.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 11/01/2026.
//

import Foundation
@preconcurrency import SwiftData

@Model
class _GenericAd {
    @Attribute(.unique) var id: String
    var title: String
    var photo: String
    var price: Int?
    var location: String
    var date: Date?

    init(
        id: String,
        title: String,
        photo: String,
        price: Int? = nil,
        location: String,
        date: Date? = nil,
    ) {
        self.id = id
        self.title = title
        self.photo = photo
        self.price = price
        self.location = location
        self.date = date
    }
}
