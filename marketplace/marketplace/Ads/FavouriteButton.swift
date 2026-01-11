//
//  FavouriteButton.swift
//  Marketplace
//
//  Created by Kamil Misiag on 11/01/2026.
//

import SwiftUI

struct FavouriteButton: View {
    private let isFavourite: Bool
    private let action: (() -> Void)

    init(
        isFavourite: Bool,
        action: @escaping (() async -> Void)
    ) {
        self.isFavourite = isFavourite
        self.action = {
            Task {
                await action()
            }
        }
    }

    var body: some View {
        Button(action: action) {
            Image(
                systemName: isFavourite
                    ? "heart.fill"
                    : "heart"
            )
            .resizable()
            .aspectRatio(contentMode: .fit)
            .foregroundStyle(
                isFavourite
                    ? Color.white
                    : Color.secondary
            )
            .padding(8.0)
        }
        .background(
            isFavourite
                ? Color.red.opacity(0.8)
                : Color.secondary.opacity(0.2)
        )
        .cornerRadius(16.0)
        .clipped()
        .frame(width: 32.0, height: 32.0)
    }
}
