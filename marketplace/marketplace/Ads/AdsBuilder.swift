//
//  AdsViewBuilder.swift
//  Marketplace
//
//  Created by Kamil Misiag on 11/01/2026.
//

import SwiftUI

@MainActor
struct AdsBuilder {
    func build() -> some View {
        let viewModel = AdsViewModel()
        return AdsView(viewModel: viewModel)
    }
}
