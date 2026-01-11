//
//  SortingStrategy.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 11/01/2026.
//

public enum SortingStrategy: CaseIterable, Sendable, Hashable {
    case titleAscending
    case priceAscending
    case priceDescending
    case dateDescending
}
