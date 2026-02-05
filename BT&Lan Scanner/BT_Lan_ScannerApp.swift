//
//  BT_Lan_ScannerApp.swift
//  BT&Lan Scanner
//
//  Created by Максим Зыкин on 03.02.2026.
//

import SwiftUI
import CoreData

@main
struct BT_Lan_ScannerApp: App {
    @StateObject private var dataController = DataController.shared
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, dataController.container.viewContext)
        }
    }
}
