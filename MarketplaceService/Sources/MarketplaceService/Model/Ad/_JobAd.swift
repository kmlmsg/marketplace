//
//  _JobAd.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 11/01/2026.
//

import Foundation
@preconcurrency import SwiftData

@Model
class _JobAd {
    @Attribute(.unique) var id: String
    var title: String
    var photo: String
    var location: String
    var date: Date?

    init(
        id: String,
        title: String,
        photo: String,
        location: String,
        date: Date? = nil,
    ) {
        self.id = id
        self.title = title
        self.photo = photo
        self.location = location
        self.date = date
    }
}
