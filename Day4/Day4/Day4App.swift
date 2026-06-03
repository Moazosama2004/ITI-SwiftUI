//
//  Day4App.swift
//  Day4
//
//  Created by Moaz on 03/06/2026.
//

import SwiftUI
import SwiftData

@main
struct Day4App: App {
    
    var body: some Scene {
        WindowGroup {
            UsersViewWrapper()
        }.modelContainer(for: [User.self])
    }
}
