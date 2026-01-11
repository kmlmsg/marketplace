//
//  PersistanceService.swift
//  MarketplaceService
//
//  Created by Kamil Misiag on 11/01/2026.
//

@preconcurrency import SwiftData

protocol PersistanceServicing: Sendable {
    var modelContainer: ModelContainer { get }
    var modelExecutor: any ModelExecutor { get }
}

@ModelActor
actor PersistanceService: PersistanceServicing {
    init() {
        let schema = Schema([
            _GenericAd.self,
            _JobAd.self,
        ])

        let container = try! ModelContainer(for: schema)

        let context = ModelContext(container)

        modelContainer = container
        modelExecutor = DefaultSerialModelExecutor(modelContext: context)
    }
}
