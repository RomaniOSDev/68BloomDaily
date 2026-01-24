//
//  ContentView.swift
//  68BloomDaily
//
//  Created by Роман Главацкий on 23.01.2026.
//

import SwiftUI

struct ContentView: View {
    @State private var showOnboarding = !UserDefaults.standard.bool(forKey: "hasCompletedOnboarding")
    
    var body: some View {
        ZStack {
            if showOnboarding {
                OnboardingView(isPresented: $showOnboarding)
            } else {
                MainTabView()
            }
        }
        .animation(.easeInOut, value: showOnboarding)
    }
}

#Preview {
    ContentView()
}
