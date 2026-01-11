//
//  MarketplaceApp.swift
//  Marketplace
//
//  Created by Kamil Misiag on 11/01/2026.
//

import SwiftUI

@main
struct MarketplaceApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                AdsBuilder().build()
            }
        }
    }
}
