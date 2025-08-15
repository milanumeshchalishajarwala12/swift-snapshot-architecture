//
//  Event.swift
//  Snapshot architecture demo
//
//  Created by Milan Chalishajarwala on 8/15/25.
//

import Foundation

enum AppEvent: Sendable {
    // lifecycle
    case bootstrap

    // user intents
    case tapLaunch(id: String)
    case back

    // system results
    case loadedLaunches(Result<[Launch], Error>)
    case loadedLaunchDetail(Result<LaunchDetail, Error>)
    case error(String)
}
