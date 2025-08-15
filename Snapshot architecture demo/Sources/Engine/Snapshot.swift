//
//  Snapshot.swift
//  Snapshot architecture demo
//
//  Created by Milan Chalishajarwala on 8/15/25.
//

import Foundation

// MARK: - Snapshot graph
struct AppSnapshot: Equatable, Sendable {
    var route: Route
    var launches: LaunchesState
    var alerts: [AlertState]
    
    static let initial = AppSnapshot(
        route: .home,
        launches: .init(items: [], isLoading: false, selected: nil),
        alerts: []
    )
}

enum Route: Equatable, Sendable {
    case home
    case detail(id: String)
}

struct AlertState: Equatable, Identifiable, Sendable {
    var id: UUID = .init()
    var title: String
    var message: String
    var kind: Kind
    enum Kind: Sendable { case info, warning, error }
}

// MARK: - Feature states

struct LaunchesState: Equatable, Sendable {
    var items: [Launch]
    var isLoading: Bool
    var selected: LaunchDetail?
}

struct Launch: Equatable, Identifiable, Sendable {
    let id: String
    let name: String
    let rocketId: String?
}

struct LaunchDetail: Equatable, Sendable {
    let id: String
    let name: String
    let dateUTC: Date
    let details: String?
    let webcastURL: URL?
    let patchSmall: URL?
}

