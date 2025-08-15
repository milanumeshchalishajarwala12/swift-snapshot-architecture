//
//  LaunchDetailView.swift
//  Snapshot architecture demo
//
//  Created by Milan Chalishajarwala on 8/15/25.
//

import SwiftUI

struct LaunchDetailView: View {
    @ObservedObject var store: SnapshotStore

    var body: some View {
        let vm = makeDetailVM(store.snapshot)

        VStack(spacing: 16) {
            if let vm = vm {
                if let url = vm.patchSmall {
                    AsyncImage(url: url) { phase in
                        switch phase {
                        case .empty: ProgressView()
                        case .success(let img): img.resizable().scaledToFit().frame(height: 120)
                        case .failure: Image(systemName: "photo").font(.largeTitle)
                        @unknown default: EmptyView()
                        }
                    }
                }
                Text(vm.title).font(.title2).multilineTextAlignment(.center)
                Text(vm.date).font(.subheadline).foregroundStyle(.secondary)

                ScrollView {
                    Text(vm.details).frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal)
                }.frame(maxHeight: 220)

                if let webcast = vm.webcastURL {
                    Link("Watch Webcast", destination: webcast)
                        .buttonStyle(.borderedProminent)
                }
            } else {
                ProgressView("Loading details…")
            }

            Button("Back") { store.dispatch(.back) }
                .buttonStyle(.bordered)
        }
        .padding()
    }
}
