//
//  SnapshotStore.swift
//  Snapshot architecture demo
//
//  Created by Milan Chalishajarwala on 8/15/25.
//

import Foundation
import Combine

@MainActor
final class SnapshotStore: ObservableObject {
    @Published private(set) var snapshot: AppSnapshot
    private let services: Services
    
    init(snapshot: AppSnapshot, services: Services) {
        self.snapshot = snapshot
        self.services = services
    }
    
    func dispatch(_ event: AppEvent) {
        let prev = snapshot
        let next = reduce(prev, event)
        snapshot = next
        triggerEffects(prev: prev, event: event, new: next)
    }
    
    private func triggerEffects(prev: AppSnapshot, event: AppEvent, new: AppSnapshot) {
        switch event {
        case .bootstrap:
            Task {
                do {
                    let launches = try await services.spacex.fetchUpcoming()
                    self.dispatch(.loadedLaunches(.success(launches)))
                } catch {
                    self.dispatch(.loadedLaunches(.failure(error)))
                }
            }
            
        case .tapLaunch(let id):
            Task {
                do {
                    let detail = try await services.spacex.fetchDetail(id: id)
                    self.dispatch(.loadedLaunchDetail(.success(detail)))
                } catch {
                    self.dispatch(.loadedLaunchDetail(.failure(error)))
                }
            }
            
        default:
            break
        }
    }
}


