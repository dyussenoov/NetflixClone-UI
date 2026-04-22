//
//  SignInView.swift
//  NetflixClone
//
//  Created by Данияр Дюсенов on 17.04.2026.
//
import SwiftUI

struct SignInView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var rememberMe = true
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Sign In")
                        .font(.largeTitle)
                        .fontWeight(.heavy)
                        .foregroundColor(.white)
                        .padding(.top, 20)
                    
                    VStack(spacing: 16) {
                        TextField("Email", text: $email)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                            .padding()
                            .background(Color.white.opacity(0.08))
                            .foregroundColor(.white)
                            .cornerRadius(10)
                        
                        SecureField("Password", text: $password)
                            .padding()
                            .background(Color.white.opacity(0.08))
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                    
                    Toggle("Remember me", isOn: $rememberMe)
                        .foregroundColor(.white)
                        .tint(.red)
                    
                    Button {
                    } label: {
                        Text("Continue")
                            .font(.headline)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.red)
                            .cornerRadius(10)
                    }
                    
                    Text("Use mock credentials for demo purposes.")
                        .font(.footnote)
                        .foregroundColor(.gray)
                    
                    Spacer()
                }
                .padding(24)
            }
        }
        .navigationTitle("Sign In")
        .navigationBarTitleDisplayMode(.inline)
    }
}
