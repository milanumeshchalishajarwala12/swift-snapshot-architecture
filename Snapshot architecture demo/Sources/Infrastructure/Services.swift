//
//  Services.swift
//  Snapshot architecture demo
//
//  Created by Milan Chalishajarwala on 8/15/25.
//

import Foundation

// MARK: - Services boundary
protocol SpaceXService {
    func fetchUpcoming() async throws -> [Launch]
    func fetchDetail(id: String) async throws -> LaunchDetail
}

struct Services {
    let spacex: SpaceXService
    static let live = Services(spacex: LiveSpaceXService())
}

// MARK: - Live implementation

struct LiveSpaceXService: SpaceXService {
    func fetchUpcoming() async throws -> [Launch] {
        let url = URL(string: "https://api.spacexdata.com/v5/launches/upcoming")!
        let (data, _) = try await URLSession.shared.data(from: url)
        let dec = JSONDecoder()
        dec.dateDecodingStrategy = .iso8601
        let raw = try dec.decode([RawLaunch].self, from: data)
        return raw.compactMap { r in
            return Launch(id: r.id ?? "", name: r.name ?? "", rocketId: r.rocket)
        }
    }
    
    func fetchDetail(id: String) async throws -> LaunchDetail {
        let url = URL(string: "https://api.spacexdata.com/v5/launches/\(id)")!
        let (data, _) = try await URLSession.shared.data(from: url)
        let dec = JSONDecoder()
        let raw = try dec.decode(RawLaunch.self, from: data)
        guard let rid = raw.id, let name = raw.name, let dateStr = raw.date_utc,
              let date = ISO8601DateFormatter().date(from: dateStr) else {
            throw URLError(.badServerResponse)
        }
        let webcast = raw.links?.webcast.flatMap(URL.init(string:))
        let patchSmall = raw.links?.patch?.small.flatMap(URL.init(string:))
        return LaunchDetail(id: rid, name: name, dateUTC: date, details: raw.details, webcastURL: webcast, patchSmall: patchSmall)
    }
    
    // MARK: - Raw models for decoding
    struct RawLaunch: Decodable {
        let id: String?
        let name: String?
        let date_utc: String?
        let rocket: String?
        let details: String?
        let links: Links?
        struct Links: Decodable {
            let patch: Patch?
            let webcast: String?
            struct Patch: Decodable { let small: String?; let large: String? }
        }
    }
}
