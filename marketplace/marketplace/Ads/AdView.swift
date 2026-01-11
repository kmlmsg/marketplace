//
//  AdView.swift
//  Marketplace
//
//  Created by Kamil Misiag on 11/01/2026.
//

import SwiftUI

struct AdView: View {
    private let title: String
    private let location: String
    private let date: String?
    private let label: String?
    private let value: Int?
    private let imageURL: URL
    private let isFavourite: Bool
    private let favouriteAction: (() async -> Void)

    init(
        title: String,
        location: String,
        date: String?,
        label: String?,
        value: Int?,
        imageURL: URL,
        isFavourite: Bool,
        favouriteAction: @escaping (() async -> Void)
    ) {
        self.title = title
        self.location = location
        self.date = date
        self.label = label
        self.value = value
        self.imageURL = imageURL
        self.isFavourite = isFavourite
        self.favouriteAction = favouriteAction
    }

    var body: some View {
        HStack {
            AsyncImage(url: imageURL) { phase in
                phase.image?.resizable()
            }
            .aspectRatio(1.0, contentMode: .fit)
            .cornerRadius(8.0)
            .clipped()

            VStack {
                Text(title)
                    .font(.headline)
                    .frame(maxWidth: .infinity, alignment: .leading)

                Spacer()

                if let value {
                    Text(value.formatted(.currency(code: Constants.currencyCode)))
                        .font(.title2)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }

                Spacer()

                HStack {
                    VStack {
                        Text(location)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .frame(maxWidth: .infinity, alignment: .leading)

                        if let date {
                            Text(date)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                    }

                    FavouriteButton(
                        isFavourite: isFavourite,
                        action: favouriteAction
                    )
                }
            }
        }
    }
}

