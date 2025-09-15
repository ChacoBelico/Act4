//
//  MainView.swift
//  Act4
//
//  Created by Alumno on 09/09/25.
//

import SwiftUI
import FirebaseAuth

struct MainView: View {
    var body: some View {
        VStack {
            Text("Bienvenido, \(Auth.auth().currentUser?.email ?? "Usuario")")
                .font(.title)
                .padding()

            Button("Cerrar sesión") {
                try? Auth.auth().signOut()
                // Regresar al login
                if let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
                    scene.windows.first?.rootViewController = UIHostingController(rootView: LoginView())
                    scene.windows.first?.makeKeyAndVisible()
                }
            }
            .foregroundColor(.red)
            .padding()
        }
    }
}
