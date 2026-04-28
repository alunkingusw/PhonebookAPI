//
//  PhonebookTutorialTwoApp.swift
//  PhonebookTutorialTwo
//
//  Created by Alun King on 22/03/2025.
//

import SwiftUI

@main
struct PhonebookTutorialTwoApp: App {
    var body: some Scene {
        WindowGroup {
            @StateObject var manager = PhonebookManager()
            ContentView(phonebookManager: manager)

        }
    }
}
