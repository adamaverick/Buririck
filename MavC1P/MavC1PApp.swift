//
//  MavC1PApp.swift
//  MavC1P
//
//  Created by 백인하 on 3/30/26.
//

import SwiftUI
import SwiftData

@main
struct MavC1PApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: ProfileModel.self)
    }
}
