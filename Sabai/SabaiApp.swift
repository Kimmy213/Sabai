//  SabaiApp.swift
//
//  Entry point. A single WindowGroup holding ContentView; the app is landscape
//  only, which is enforced by the Info.plist orientation keys rather than here.

import SwiftUI

@main
struct SabaiApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
