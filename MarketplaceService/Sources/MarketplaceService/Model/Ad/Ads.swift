//
//  Ads.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 10/01/2026.
//

import Foundation
@preconcurrency import SwiftData

public struct Ads: Sendable, Equatable {
    public let ads: [Ad]
    public let origin: Origin
}

extension Ads {
    public enum Origin: Sendable, Equatable {
        case local
        case remote
    }
}

extension Ads {
    public enum Ad: Sendable, Equatable, Identifiable {
        case generic(Generic)
        case job(Job)

        public var id: String {
            switch self {
            case .generic(let model):
                model.id
            case .job(let model):
                model.id
            }
        }

        public var title: String {
            switch self {
            case .generic(let model):
                model.title
            case .job(let model):
                model.title
            }
        }
        
        public var photo: String {
            switch self {
            case .generic(let model):
                model.photo
            case .job(let model):
                model.photo
            }
        }

        public var price: Int? {
            switch self {
            case .generic(let model):
                model.price
            case .job(let model):
                nil
            }
        }

        public var location: String {
            switch self {
            case .generic(let model):
                model.location
            case .job(let model):
                model.location
            }
        }

        public var date: Date? {
            switch self {
            case .generic(let model):
                model.date
            case .job(let model):
                model.date
            }
        }

        public var isFavorite: Bool {
            switch self {
            case .generic(let model):
                model.isFavorite
            case .job(let model):
                model.isFavorite
            }
        }

        public var model: PersistentModel {
            switch self {
            case .generic(let model):
                model.model
            case .job(let model):
                model.model
            }
        }
    }
}

extension Ads.Ad {
    public struct Generic: Sendable, Equatable, Identifiable {
        public let id: String
        public let title: String
        public let photo: String
        public let price: Int?
        public let location: String
        public let date: Date?
        public let isFavorite: Bool

        var model: _GenericAd {
            _GenericAd(
                id: id,
                title: title,
                photo: photo,
                price: price,
                location: location,
                date: date,
            )
        }

        init(
            id: String,
            title: String,
            photo: String,
            price: Int?,
            location: String,
            date: Date?,
            isFavorite: Bool
        ) {
            self.id = id
            self.title = title
            self.photo = photo
            self.price = price
            self.location = location
            self.date = date
            self.isFavorite = isFavorite
        }

        init(_ model: _GenericAd) {
            self.id = model.id
            self.title = model.title
            self.photo = model.photo
            self.price = model.price
            self.location = model.location
            self.date = model.date
            self.isFavorite = true
        }
    }
}

extension Ads.Ad {
    public struct Job: Sendable, Equatable, Identifiable {
        public let id: String
        public let title: String
        public let photo: String
        public let location: String
        public let date: Date?
        public let isFavorite: Bool

        var model: _JobAd {
            _JobAd(
                id: id,
                title: title,
                photo: photo,
                location: location,
                date: date,
            )
        }

        init(
            id: String,
            title: String,
            photo: String,
            location: String,
            date: Date?,
            isFavorite: Bool
        ) {
            self.id = id
            self.title = title
            self.photo = photo
            self.location = location
            self.date = date
            self.isFavorite = isFavorite
        }

        init(_ model: _JobAd) {
            self.id = model.id
            self.title = model.title
            self.photo = model.photo
            self.location = model.location
            self.date = model.date
            self.isFavorite = true
        }
    }
}
