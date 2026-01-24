//
//  ProfileView.swift
//  68BloomDaily
//
//  Created by Роман Главацкий on 24.01.2026.
//

import SwiftUI

struct ProfileView: View {
    @StateObject private var viewModel = ProfileViewModel()
    @StateObject private var achievementsViewModel = AchievementsViewModel()
    @State private var showingNameEditor = false
    @State private var editedName = ""
    @State private var showingAchievementUnlocked = false
    @State private var unlockedAchievement: Achievement?
    
    var body: some View {
        ScrollView {
                VStack(spacing: 24) {
                    // Profile Header
                    VStack(spacing: 16) {
                        // Avatar
                        Circle()
                            .fill(
                                LinearGradient(
                                    gradient: Gradient(colors: [Color.bloomAccent, Color.bloomPrimary]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 100, height: 100)
                            .overlay(
                                Text(String(viewModel.profile.name.prefix(1)).uppercased())
                                    .font(.system(size: 40, weight: .bold))
                                    .foregroundColor(.white)
                            )
                        
                        // Name
                        HStack {
                            Text(viewModel.profile.name)
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(.bloomPrimary)
                            
                            Button(action: {
                                editedName = viewModel.profile.name
                                showingNameEditor = true
                            }) {
                                Image(systemName: "pencil")
                                    .foregroundColor(.bloomAccent)
                                    .font(.system(size: 16))
                            }
                        }
                    }
                    .padding(.top, 20)
                    
                    // Statistics
                    VStack(spacing: 16) {
                        StatCard(
                            title: "Days in a row",
                            value: "\(viewModel.profile.currentStreak)",
                            icon: "flame.fill",
                            color: .bloomAccent
                        )
                        
                        StatCard(
                            title: "Articles read",
                            value: "\(viewModel.profile.totalArticlesRead)",
                            icon: "book.fill",
                            color: .bloomPrimary
                        )
                        
                        StatCard(
                            title: "Best streak",
                            value: "\(viewModel.profile.bestStreak)",
                            icon: "star.fill",
                            color: .bloomAccent
                        )
                        
                        StatCard(
                            title: "Achievements",
                            value: "\(achievementsViewModel.unlockedCount)/\(achievementsViewModel.totalCount)",
                            icon: "trophy.fill",
                            color: .bloomPrimary
                        )
                    }
                    .padding(.horizontal, 20)
                    
                    // Achievements Button
                    NavigationLink(destination: AchievementsView()) {
                        HStack {
                            Image(systemName: "trophy.fill")
                                .font(.system(size: 24))
                                .foregroundColor(.bloomAccent)
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Achievements")
                                    .font(.system(size: 18, weight: .semibold))
                                    .foregroundColor(.bloomPrimary)
                                
                                Text("View your progress and rewards")
                                    .font(.system(size: 14))
                                    .foregroundColor(.gray)
                            }
                            
                            Spacer()
                            
                            Image(systemName: "chevron.right")
                                .foregroundColor(.gray)
                        }
                        .padding(16)
                        .background(Color.white)
                        .cornerRadius(12)
                        .shadow(color: Color.black.opacity(0.05), radius: 4, x: 0, y: 2)
                    }
                    .padding(.horizontal, 20)
                    
                    // My Collection
                    VStack(alignment: .leading, spacing: 16) {
                        Text("My Collection")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(.bloomPrimary)
                            .padding(.horizontal, 20)
                        
                        if viewModel.unlockedGirls.isEmpty {
                            VStack(spacing: 12) {
                                Text("No photos unlocked yet")
                                    .font(.system(size: 16))
                                    .foregroundColor(.gray)
                                
                                Text("Complete 7 days of rituals to unlock your first photo!")
                                    .font(.system(size: 14))
                                    .foregroundColor(.gray)
                                    .multilineTextAlignment(.center)
                                    .padding(.horizontal, 40)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 40)
                        } else {
                            LazyVGrid(columns: [
                                GridItem(.flexible(), spacing: 12),
                                GridItem(.flexible(), spacing: 12)
                            ], spacing: 12) {
                                ForEach(viewModel.unlockedGirls) { girl in
                                    NavigationLink(destination: GirlDetailView(girl: girl)) {
                                        CollectionPhotoCard(girl: girl)
                                    }
                                }
                            }
                            .padding(.horizontal, 20)
                        }
                    }
                    .padding(.bottom, 20)
                    
                    // Settings
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Settings")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(.bloomPrimary)
                            .padding(.horizontal, 20)
                        
                        SettingsRow(
                            icon: "bell.fill",
                            title: "Notifications",
                            isOn: viewModel.profile.notificationsEnabled
                        ) {
                            viewModel.toggleNotifications()
                        }
                        
                        NavigationLink(destination: SettingsView()) {
                            HStack {
                                Image(systemName: "gearshape.fill")
                                    .foregroundColor(.bloomAccent)
                                    .frame(width: 24)
                                
                                Text("Settings")
                                    .font(.system(size: 16))
                                    .foregroundColor(.bloomPrimary)
                                
                                Spacer()
                                
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.gray)
                                    .font(.system(size: 14))
                            }
                            .padding(16)
                            .background(Color.white)
                            .cornerRadius(12)
                            .shadow(color: Color.black.opacity(0.05), radius: 4, x: 0, y: 2)
                            .padding(.horizontal, 20)
                        }
                    }
                }
            }
            .background(Color.bloomBackground)
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.large)
            .sheet(isPresented: $showingNameEditor) {
                NameEditorView(
                    name: $editedName,
                    onSave: {
                        viewModel.updateName(editedName)
                        showingNameEditor = false
                    },
                    onCancel: {
                        showingNameEditor = false
                    }
                )
            }
            .onAppear {
                viewModel.refreshStats()
                achievementsViewModel.checkAndUnlockAchievements()
                checkForNewAchievements()
            }
            .sheet(isPresented: $showingAchievementUnlocked) {
                if let achievement = unlockedAchievement {
                    AchievementUnlockedView(achievement: achievement, isPresented: $showingAchievementUnlocked)
                }
            }
    }
    
    private func checkForNewAchievements() {
        achievementsViewModel.checkAndUnlockAchievements()
        if let newAchievement = achievementsViewModel.newlyUnlocked.first {
            unlockedAchievement = newAchievement
            showingAchievementUnlocked = true
            achievementsViewModel.newlyUnlocked.removeFirst()
        }
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 24))
                .foregroundColor(color)
                .frame(width: 50)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
                
                Text(value)
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(.bloomPrimary)
            }
            
            Spacer()
        }
        .padding(16)
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 4, x: 0, y: 2)
    }
}

struct CollectionPhotoCard: View {
    let girl: Girl
    
    var body: some View {
        VStack(spacing: 8) {
            Image(girl.imageName)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(height: 150)
                .clipped()
                .cornerRadius(12)
            
            Text(girl.description)
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(.bloomPrimary)
                .lineLimit(2)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 8)
        }
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
    }
}

struct SettingsRow: View {
    let icon: String
    let title: String
    let isOn: Bool
    let action: () -> Void
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.bloomAccent)
                .frame(width: 24)
            
            Text(title)
                .font(.system(size: 16))
                .foregroundColor(.bloomPrimary)
            
            Spacer()
            
            Toggle("", isOn: Binding(
                get: { isOn },
                set: { _ in action() }
            ))
            .tint(.bloomAccent)
        }
        .padding(16)
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 4, x: 0, y: 2)
        .padding(.horizontal, 20)
    }
}

struct NameEditorView: View {
    @Binding var name: String
    let onSave: () -> Void
    let onCancel: () -> Void
    
    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                TextField("Your name", text: $name)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                
                Spacer()
            }
            .navigationTitle("Edit Name")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        onCancel()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        onSave()
                    }
                    .fontWeight(.semibold)
                }
            }
        }
    }
}

struct GirlDetailView: View {
    let girl: Girl
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Image(girl.imageName)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(height: 400)
                    .clipped()
                
                VStack(alignment: .leading, spacing: 16) {
                    Text(girl.description)
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.bloomPrimary)
                        .padding(.horizontal, 20)
                    
                    if let makeupArtist = girl.makeupArtist {
                        HStack {
                            Text("Makeup Artist:")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.gray)
                            
                            Text(makeupArtist)
                                .font(.system(size: 14))
                                .foregroundColor(.bloomAccent)
                        }
                        .padding(.horizontal, 20)
                    }
                    
                    if let stylist = girl.stylist {
                        HStack {
                            Text("Stylist:")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.gray)
                            
                            Text(stylist)
                                .font(.system(size: 14))
                                .foregroundColor(.bloomAccent)
                        }
                        .padding(.horizontal, 20)
                    }
                }
                .padding(.bottom, 20)
            }
        }
        .background(Color.bloomBackground)
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button(action: {
                    presentationMode.wrappedValue.dismiss()
                }) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(.bloomPrimary)
                }
            }
        }
    }
}

#Preview {
    ProfileView()
}
