//
//  LaunchDetailRenderer.swift
//  Snapshot architecture demo
//
//  Created by Milan Chalishajarwala on 8/15/25.
//

import Foundation

struct LaunchRowVM: Equatable, Identifiable {
    let id: String
    let title: String
    let subtitle: String
    let badge: String?
}

struct LaunchDetailVM: Equatable {
    let title: String
    let date: String
    let details: String
    let webcastURL: URL?
    let patchSmall: URL?
}

func makeListVM(_ s: AppSnapshot) -> [LaunchRowVM] {
    let df = DateFormatter()
    df.dateStyle = .medium
    df.timeStyle = .short
    return s.launches.items.map { l in
        return LaunchRowVM(id: l.id, title: l.name, subtitle: "Not available", badge: l.rocketId)
    }
}

func makeDetailVM(_ s: AppSnapshot) -> LaunchDetailVM? {
    guard let d = s.launches.selected else { return nil }
    let df = DateFormatter()
    df.dateStyle = .medium
    df.timeStyle = .short
    return LaunchDetailVM(
        title: d.name,
        date: df.string(from: d.dateUTC),
        details: d.details ?? "No details available.",
        webcastURL: d.webcastURL,
        patchSmall: d.patchSmall
    )
}
