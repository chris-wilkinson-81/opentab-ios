//
//  HomeView.swift
//  OpenTab
//
//  Created by Chris Wilkinson on 2025-09-07.
//

import SwiftUI
import Amplify
import Authenticator

struct HomeView: View {
    
    @State private var firstName: String?
    
    var body: some View {
        Authenticator { state in
            VStack(spacing: 20) {

                // Prefer given_name; fall back to username
                Text("Welcome, \(firstName ?? state.user.username)!")
                    .font(.title)

                Text("Find an Establishment")
                    .font(.title2)

                Button("Sign out") {
                    Task {
                        await state.signOut()
                    }
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
            .task {
                await loadFirstName()
            }
        }
    }
    
    @MainActor
    private func loadFirstName() async {
        do {
            let attrs = try await Amplify.Auth.fetchUserAttributes()
            print("attrs: \(attrs)")
            if let given = attrs.first(where: { $0.key == .givenName })?.value {
                firstName = given
            }
        } catch {
            print("Failed to fetch user attributes: \(error)")
        }
    }
}
