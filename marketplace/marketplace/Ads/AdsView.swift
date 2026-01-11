//
//  AdsView.swift
//  Marketplace
//
//  Created by Kamil Misiag on 11/01/2026.
//

import Foundation
import MarketplaceService
import SwiftUI

struct AdsView<ViewModel: AdsViewModeling>: View {
    @ObservedObject
    private var viewModel: ViewModel
    @State
    private var filtersPresented: Bool = false

    init(viewModel: ViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        ZStack {
            switch viewModel.state {
            case .loading:
                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle())
            case .loaded(let array):
                List(array.ads) { ad in
                    AdView(
                        title: ad.title,
                        location: ad.location,
                        date: ad.date?.formatted(date: .abbreviated, time: .omitted),
                        label: nil,
                        value: ad.price,
                        imageURL: Constants.imageBaseURL.appending(
                            path: ad.photo
                        ),
                        isFavourite: ad.isFavorite,
                        favouriteAction: { await viewModel.favourite(ad) },
                    )
                    .frame(height: 80.0)
                }
            case .error(let error):
                Text(error.localizedDescription)
            }
        }
        .navigationTitle(.marketplace)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    filtersPresented.toggle()
                } label: {
                    Image(systemName: "slider.horizontal.3")
                }
            }
        }
        .task {
            await viewModel.setup()
        }
        .sheet(isPresented: $filtersPresented) {
            NavigationStack {
                List {
                    Picker(
                        .sortBy,
                        selection: $viewModel.form.sortingStrategy
                    ) {
                        ForEach(SortingStrategy.allCases, id: \.self) {
                            strategy in
                            Text(strategy.localizedName)
                                .tag(strategy)
                        }
                    }

                    Toggle(
                        isOn: $viewModel.form.favouriteOnly,
                        label: { Text(.favoritesOnly) }
                    )
                }
                .navigationTitle(.filters)
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button {
                            filtersPresented.toggle()
                        } label: {
                            Image(systemName: "checkmark")
                        }
                    }
                }
            }
        }
    }
}

extension SortingStrategy {
    var localizedName: LocalizedStringResource {
        switch self {
        case .titleAscending:
            return .alphabetically
        case .priceAscending:
            return .priceAscending
        case .priceDescending:
            return .priceDescending
        case .dateDescending:
            return .date
        }
    }
}
