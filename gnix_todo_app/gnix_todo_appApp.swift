//
//  gnix_todo_appApp.swift
//  gnix_todo_app
//
//  Created by Davi Gomes Florencio on 10/02/26.
//

import SwiftUI
import CoreData

@main
struct MyApp: App {
  // Provide the shared persistence controller
  let persistenceController = PersistenceController.shared
  
  var body: some Scene {
    WindowGroup {
      ContentView()
        .environment(\.managedObjectContext, persistenceController.container.viewContext)
        .environmentObject(IconNames())
        
    }
  }
}
