//
//  LoginView.swift
//  Act4
//
//  Created by Alumno on 09/09/25.
//

import SwiftUI
import FirebaseAuth

struct LoginView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var errorMessage = ""
    @State private var isShowingMainView = false
    @State private var isShowingSignUp = false  // Para mostrar la vista de registro

    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Text("Iniciar sesión")
                    .font(.largeTitle)
                    .bold()

                TextField("Correo electrónico", text: $email)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .keyboardType(.emailAddress)
                    .autocapitalization(.none)

                SecureField("Contraseña", text: $password)
                    .textFieldStyle(RoundedBorderTextFieldStyle())

                if !errorMessage.isEmpty {
                    Text(errorMessage)
                        .foregroundColor(.red)
                        .multilineTextAlignment(.center)
                }

                Button("Ingresar") {
                    loginUser()
                }
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(8)

                // Botón para ir a la pantalla de registro
                Button("Registrarse") {
                    isShowingSignUp = true
                }
                .padding()
                .background(Color.green)
                .foregroundColor(.white)
                .cornerRadius(8)

                Spacer()
            }
            .padding()
            .navigationTitle("Login")
            .fullScreenCover(isPresented: $isShowingMainView) {
                MainView()
            }
            .sheet(isPresented: $isShowingSignUp) {
                SignUpView()
            }
        }
    }

    func loginUser() {
        errorMessage = ""
        Auth.auth().signIn(withEmail: email, password: password) { result, error in
            if let error = error {
                errorMessage = error.localizedDescription
            } else {
                isShowingMainView = true
            }
        }
    }
}
