//
//  LaunchesView.swift
//  Snapshot architecture demo
//
//  Created by Milan Chalishajarwala on 8/15/25.
//

import SwiftUI

struct LaunchesView: View {
    @ObservedObject var store: SnapshotStore
    
    var body: some View {
        let vms = makeListVM(store.snapshot)
        NavigationStack {
            List {
                if store.snapshot.launches.isLoading {
                    ProgressView("Loading upcoming launches…")
                }
                ForEach(vms) { vm in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(vm.title).font(.headline)
                            Text(vm.subtitle).font(.subheadline).foregroundStyle(.secondary)
                        }
                        Spacer()
                        if let badge = vm.badge {
                            Text(badge).font(.caption2).padding(6).overlay(
                                RoundedRectangle(cornerRadius: 6).stroke(lineWidth: 1)
                            )
                        }
                    }
                    .contentShape(Rectangle())
                    .onTapGesture { store.dispatch(.tapLaunch(id: vm.id)) }
                }
            }
            .navigationTitle("SpaceX Launches")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button { store.dispatch(.bootstrap) } label: { Image(systemName: "arrow.clockwise") }
                }
            }
        }
    }
}
