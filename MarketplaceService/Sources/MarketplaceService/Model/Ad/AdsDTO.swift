//
//  AdsDTO.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 09/01/2026.
//

struct AdsDTO: Codable, Equatable {
    let hasConsent: Bool
    let isPersonal: Bool
    let items: [Item]
    let size: Int
    let version: String
}

extension AdsDTO {
    struct Item: Codable, Equatable {
        let adType: AdType
        let description: String
        let favourite: Favourite
        let id: String
        let image: AdImage
        let location: String
        let price: Price?
        let score: Int
        let type: String
        let url: String
        let version: String
        let content: JobContent?
        let categories: Categories?
        let shippingOption: ShippingOption?
        let overlay: Overlay?

        enum CodingKeys: String, CodingKey {
            case adType = "ad-type"
            case description
            case favourite
            case id
            case image
            case location
            case price
            case score
            case type
            case url
            case version
            case content
            case categories
            case shippingOption
            case overlay
        }
    }
}

extension AdsDTO.Item {
    enum AdType: String, Codable, Equatable {
        case car = "CAR"
        case job = "JOB"
        case realEstate = "REALESTATE"
        case bap = "BAP"
        case motorcycle = "MC"
    }
}

extension AdsDTO.Item {
    struct Favourite: Codable, Equatable {
        let itemId: String
        let itemType: String
    }
}

extension AdsDTO.Item {
    struct AdImage: Codable, Equatable {
        let height: Int?
        let scalable: Bool
        let type: ImageType
        let url: String
        let width: Int?
    }
}

extension AdsDTO.Item.AdImage {
    enum ImageType: String, Codable, Equatable {
        case general = "GENERAL"
        case logo = "LOGO"
    }
}

extension AdsDTO.Item {
    struct Price: Codable, Equatable {
        let value: Int
        let total: Int?
    }
}

extension AdsDTO.Item {
    struct JobContent: Codable, Equatable {
        let companyName: String
        let duration: String
        let heading: String
        let jobTitle: String
        let published: String
        let publishedRelative: String

        enum CodingKeys: String, CodingKey {
            case companyName = "company_name"
            case duration, heading
            case jobTitle = "job_title"
            case published
            case publishedRelative = "published_relative"
        }
    }
}

extension AdsDTO.Item {
    struct Categories: Codable, Equatable {
        let mainCategory: String
        let prodCategory: String
        let subCategory: String

        enum CodingKeys: String, CodingKey {
            case mainCategory = "main_category"
            case prodCategory = "prod_category"
            case subCategory = "sub_category"
        }
    }
}

extension AdsDTO.Item {
    struct ShippingOption: Codable, Equatable {
        let label: String
    }
}

extension AdsDTO.Item {
    struct Overlay: Codable, Equatable {
        let easyapply: EasyApply?
        let label: String
        let style: String?
    }
}

extension AdsDTO.Item.Overlay {
    struct EasyApply: Codable, Equatable {
        let label: String
    }
}
