//
//  Act4App.swift
//  Act4
//
//  Created by Alumno on 09/09/25.
//
import SwiftUI
import Firebase

@main
struct Act4App: App {
    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            LoginView()
        }
    }
}


