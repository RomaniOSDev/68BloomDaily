//
//  MainTabView.swift
//  68BloomDaily
//
//  Created by Роман Главацкий on 24.01.2026.
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        NavigationView {
            TabView(selection: $selectedTab) {
                FeedView()
                    .tabItem {
                        Label("Home", systemImage: "house.fill")
                    }
                    .tag(0)
                
                LibraryView()
                    .tabItem {
                        Label("Library", systemImage: "book.fill")
                    }
                    .tag(1)
                
                RitualsView()
                    .tabItem {
                        Label("Rituals", systemImage: "checkmark.circle.fill")
                    }
                    .tag(2)
                
                ProfileView()
                    .tabItem {
                        Label("Profile", systemImage: "person.fill")
                    }
                    .tag(3)
            }
            .accentColor(.bloomAccent)
        }
    }
}

#Preview {
    MainTabView()
}
