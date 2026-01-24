//
//  SettingsView.swift
//  68BloomDaily
//
//  Created by Роман Главацкий on 24.01.2026.
//

import SwiftUI
import StoreKit
import UIKit

struct SettingsView: View {
    @Environment(\.presentationMode) var presentationMode
    @StateObject private var viewModel = ProfileViewModel()
    
    var body: some View {
        List {
            // Notifications Section
            Section {
                HStack {
                    Image(systemName: "bell.fill")
                        .foregroundColor(.bloomAccent)
                        .frame(width: 24)
                    
                    Text("Notifications")
                        .font(.system(size: 16))
                        .foregroundColor(.bloomPrimary)
                    
                    Spacer()
                    
                    Toggle("", isOn: Binding(
                        get: { viewModel.profile.notificationsEnabled },
                        set: { _ in viewModel.toggleNotifications() }
                    ))
                    .tint(.bloomAccent)
                }
            } header: {
                Text("Preferences")
            }
            
            // Legal Section
            Section {
                SettingsNavigationRow(
                    icon: "star.fill",
                    title: "Rate Us",
                    color: .bloomAccent
                ) {
                    rateApp()
                }
                
                SettingsNavigationRow(
                    icon: "lock.shield.fill",
                    title: "Privacy Policy",
                    color: .bloomPrimary
                ) {
                    openURL("https://example.com/privacy-policy")
                }
                
                SettingsNavigationRow(
                    icon: "doc.text.fill",
                    title: "Terms of Service",
                    color: .bloomPrimary
                ) {
                    openURL("https://example.com/terms-of-service")
                }
            } header: {
                Text("Legal")
            }
            
            // App Info Section
            Section {
                HStack {
                    Text("Version")
                        .font(.system(size: 16))
                        .foregroundColor(.bloomPrimary)
                    
                    Spacer()
                    
                    Text(appVersion)
                        .font(.system(size: 14))
                        .foregroundColor(.gray)
                }
            } header: {
                Text("About")
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Settings")
        .navigationBarTitleDisplayMode(.large)
        .onAppear {
            viewModel.refreshStats()
        }
    }
    
    private var appVersion: String {
        if let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String,
           let build = Bundle.main.infoDictionary?["CFBundleVersion"] as? String {
            return "\(version) (\(build))"
        }
        return "1.0.0"
    }
    
    private func rateApp() {
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            SKStoreReviewController.requestReview(in: windowScene)
        }
    }
    
    private func openURL(_ urlString: String) {
        if let url = URL(string: urlString) {
            UIApplication.shared.open(url)
        }
    }
}

struct SettingsNavigationRow: View {
    let icon: String
    let title: String
    let color: Color
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: icon)
                    .foregroundColor(color)
                    .frame(width: 24)
                
                Text(title)
                    .font(.system(size: 16))
                    .foregroundColor(.bloomPrimary)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
            }
        }
    }
}

#Preview {
    NavigationView {
        SettingsView()
    }
}
