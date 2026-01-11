//
//  AdsViewModel.swift
//  Marketplace
//
//  Created by Kamil Misiag on 11/01/2026.
//

import Combine
import Foundation
import MarketplaceService

class AdsPreferencesForm {
    @Published var sortingStrategy: SortingStrategy = .titleAscending
    @Published var favouriteOnly: Bool = false

    var adsPreference: AdsPreferences {
        var filters = [AdsFiltering]()

        if favouriteOnly {
            filters.append(FavouriteAdsFilter())
        }

        return AdsPreferences(
            sortingStrategy: sortingStrategy,
            appliedFilters: filters
        )
    }
}

enum AdsViewModelState: Equatable {
    case loading
    case loaded(Ads)
    case error(Error)

    static func == (lhs: AdsViewModelState, rhs: AdsViewModelState) -> Bool {
        switch (lhs, rhs) {
        case (.loading, .loading):
            return true
        case (.loaded(let lhsData), .loaded(let rhsData)):
            return lhsData == rhsData
        case (.error(let lhsError), .error(let rhsError)):
            return lhsError.localizedDescription
                == rhsError.localizedDescription
        default:
            return false
        }
    }
}

@MainActor
protocol AdsViewModeling: ObservableObject {
    var state: AdsViewModelState { get }
    var form: AdsPreferencesForm { get set }

    func setup() async
    func favourite(_ ad: Ads.Ad) async
}

@MainActor
final class AdsViewModel: AdsViewModeling {
    // MARK: - Properties

    private let adsService: AdsServicing
    private let configurationProvider: ConfigurationProviding

    @Published
    private(set) var state: AdsViewModelState = .loading
    @Published
    var form: AdsPreferencesForm = AdsPreferencesForm()
    private var cancellables = Set<AnyCancellable>()

    // MARK: - Init

    init(
        adsService: AdsServicing = AdsService(),
        configurationProvider: ConfigurationProviding = ConfigurationProvider(),
    ) {
        self.adsService = adsService
        self.configurationProvider = configurationProvider
    }

    // MARK: - Public API

    func setup() async {
        await initialSetup()

        $form.sink { [weak self] form in
            Task {
                await self?.loadAds(form.adsPreference)
            }
        }.store(in: &cancellables)
    }

    func favourite(_ ad: Ads.Ad) async {
        await adsService.favourite(ad)
        await loadAds(form.adsPreference)
    }

    private func initialSetup() async {
        await configurationProvider.setCurrent(
            Configuration(baseURL: Constants.baseURL)
        )
    }

    private func loadAds(_ preferences: AdsPreferences) async {
        state = .loading

        do {
            let ads = try await adsService.fetchAds(preferences)
            state = .loaded(ads)
        } catch {
            state = .error(error)
        }
    }
}
