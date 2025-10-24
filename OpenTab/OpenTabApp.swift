//
//  OpenTabApp.swift
//  OpenTab
//
//  Created by Chris Wilkinson on 2025-08-14.
//

import SwiftUI
import Amplify
import AWSCognitoAuthPlugin


@main
struct OpenTabApp: App {
    
    init() {
        do {
            Amplify.Logging.logLevel = .debug
            try Amplify.add(plugin: AWSCognitoAuthPlugin())
            try Amplify.configure(with: .amplifyOutputs)
            print("Amplify configured")
        } catch {
            print("Unable to configure Amplify \(error)")
        }
    }
    
    var body: some Scene {
        WindowGroup {
            GuestView()
        }
    }
    
}
