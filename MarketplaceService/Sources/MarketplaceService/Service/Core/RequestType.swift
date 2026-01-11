//
//  RequestType.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 10/01/2026.
//

enum RequestType {
    case custom(String)

    var path: String {
        switch self {
        case .custom(let path):
            return path
        }
    }
}
