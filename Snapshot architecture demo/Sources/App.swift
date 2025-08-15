//
//  Snapshot_architecture_demoApp.swift
//  Snapshot architecture demo
//
//  Created by Milan Chalishajarwala on 8/15/25.
//

import SwiftUI

@main
struct SpaceXSnapshotAtchitecture: App {
    @StateObject var store = SnapshotStore(
        snapshot: AppSnapshot.initial,
        services: Services.live
    )
    
    
    var body: some Scene {
        WindowGroup {
            ContentContainer(store: store)
                .onAppear {
                    store.dispatch(.bootstrap)
                }
        }
    }
}
