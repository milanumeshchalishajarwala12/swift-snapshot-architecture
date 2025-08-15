//
//  Untitled.swift
//  Snapshot architecture demo
//
//  Created by Milan Chalishajarwala on 8/15/25.
//

import SwiftUI

struct ContentContainer: View {
    @ObservedObject var store: SnapshotStore

    var body: some View {
        Group {
            switch store.snapshot.route {
            case .home:
                LaunchesView(store: store)
            case .detail:
                LaunchDetailView(store: store)
            }
        }
        .animation(.default, value: store.snapshot.route)
        .alert(item: Binding(
            get: { store.snapshot.alerts.last },
            set: { _ in }
        )) { alert in
            Alert(title: Text(alert.title), message: Text(alert.message), dismissButton: .default(Text("OK")))
        }
    }
}
