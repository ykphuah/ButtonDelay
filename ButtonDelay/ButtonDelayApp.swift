//
//  ButtonDelayApp.swift
//  ButtonDelay
//
//  Created by Phuah Yee Keat on 19/11/2025.
//

import SwiftUI
import CoreData

@main
struct ButtonDelayApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
