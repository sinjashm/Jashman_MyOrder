//
//  Jashman_MyOrderApp.swift
//  Jashman_MyOrder
//
//  Created by Jashman Singh on 01/10/25.
//

import SwiftUI

@main
struct Jashman_MyOrderApp: App {
    let persistence = Persistance()
    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(\.managedObjectContext, persistence.container.viewContext)
        }
    }
}
