//
//  Reducer.swift
//  Snapshot architecture demo
//
//  Created by Milan Chalishajarwala on 8/15/25.
//

import Foundation

func reduce(_ s: AppSnapshot, _ e: AppEvent) -> AppSnapshot {
    var state = s
    switch e {
    case .bootstrap:
        state.launches.isLoading = true

    case .loadedLaunches(.success(let launches)):
        state.launches.items = launches
        state.launches.isLoading = false

    case .loadedLaunches(.failure(let err)):
        state.launches.isLoading = false
        state.alerts.append(.init(title: "Load Failed", message: err.localizedDescription, kind: .error))

    case .tapLaunch(let id):
        state.route = .detail(id: id)

    case .loadedLaunchDetail(.success(let detail)):
        // only set selected if detail matches current route
        if case .detail(let id) = state.route, id == detail.id {
            state.launches.selected = detail
        }

    case .loadedLaunchDetail(.failure(let err)):
        state.alerts.append(.init(title: "Detail Failed", message: err.localizedDescription, kind: .error))

    case .back:
        state.route = .home
        state.launches.selected = nil

    case .error(let msg):
        state.alerts.append(.init(title: "Error", message: msg, kind: .error))
    }
    return state
}
