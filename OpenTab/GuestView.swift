//
//  GuestView.swift
//  OpenTab
//
//  Created by Chris Wilkinson on 2025-09-07.
//

import SwiftUI
import Amplify
import Authenticator

struct GuestView: View {

    var body: some View {
        NavigationStack {
            VStack {
                
                Image("open-tab-logo-transparent") // Matches the name you gave in Assets
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200, height: 200) // Adjust size
                    .padding()
                
                Text("OpenTab")
                    .font(.title)
                
                NavigationLink {
                    HomeView()
                } label: {
                    Text("Log in or Sign Up")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
                .cornerRadius(8)
                .background(Color.blue)
                .foregroundColor(.white)
                .padding()
                
                // Add Google button explicitly:
                Button {
                    Task {
                        do {
                            _ = try await Amplify.Auth.signInWithWebUI(for: .google)
                        } catch {
                            print("Google sign-in failed: \(error)")
                        }
                    }
                } label: {
                    Text("Continue with Google")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
            }
            .padding()
        }
    }
}
