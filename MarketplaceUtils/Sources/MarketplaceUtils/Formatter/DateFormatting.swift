//
//  DateFormatting.swift
//  MarketplaceUtils
//
//  Created by Kamil Misiag on 11/01/2026.
//

import Foundation

public protocol DateFormatting: AnyObject, Sendable {
    var timeZone: TimeZone! { get set }
    var formatOptions: ISO8601DateFormatter.Options { get set }
    
    func string(from date: Date) -> String
    func date(from string: String) -> Date?
}

extension ISO8601DateFormatter: DateFormatting {}
