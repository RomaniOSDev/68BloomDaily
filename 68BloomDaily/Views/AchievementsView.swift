//
//  AchievementsView.swift
//  68BloomDaily
//
//  Created by Роман Главацкий on 24.01.2026.
//

import SwiftUI

struct AchievementsView: View {
    @StateObject private var viewModel = AchievementsViewModel()
    @State private var selectedType: AchievementType? = nil
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Progress Header
                VStack(spacing: 12) {
                    Text("Achievements")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.bloomPrimary)
                    
                    Text("\(viewModel.unlockedCount) of \(viewModel.totalCount) unlocked")
                        .font(.system(size: 16))
                        .foregroundColor(.gray)
                    
                    // Progress Bar
                    GeometryReader { geometry in
                        ZStack(alignment: .leading) {
                            RoundedRectangle(cornerRadius: 8)
                                .fill(Color.gray.opacity(0.2))
                                .frame(height: 12)
                            
                            RoundedRectangle(cornerRadius: 8)
                                .fill(
                                    LinearGradient(
                                        gradient: Gradient(colors: [Color.bloomAccent, Color.bloomPrimary]),
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .frame(width: geometry.size.width * viewModel.progress, height: 12)
                        }
                    }
                    .frame(height: 12)
                    .padding(.horizontal, 40)
                }
                .padding(.top, 20)
                
                // Category Filter
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        CategoryFilterButton(
                            title: "All",
                            isSelected: selectedType == nil
                        ) {
                            selectedType = nil
                        }
                        
                        ForEach(AchievementType.allCases, id: \.self) { type in
                            CategoryFilterButton(
                                title: type.rawValue,
                                isSelected: selectedType == type
                            ) {
                                selectedType = type
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                }
                
                // Achievements Grid
                LazyVStack(spacing: 20) {
                    ForEach(filteredAchievements) { achievement in
                        AchievementCard(achievement: achievement)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 20)
            }
        }
        .background(Color.bloomBackground)
        .navigationTitle("Achievements")
        .navigationBarTitleDisplayMode(.large)
        .onAppear {
            viewModel.loadAchievements()
        }
    }
    
    var filteredAchievements: [Achievement] {
        if let type = selectedType {
            return viewModel.achievements.filter { $0.type == type }
        }
        return viewModel.achievements
    }
}

struct AchievementCard: View {
    let achievement: Achievement
    
    var body: some View {
        HStack(spacing: 16) {
            // Emoji/Icon
            ZStack {
                Circle()
                    .fill(achievement.isUnlocked ? 
                          LinearGradient(
                            gradient: Gradient(colors: [Color.bloomAccent, Color.bloomPrimary]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                          ) :
                          LinearGradient(
                            gradient: Gradient(colors: [Color.gray.opacity(0.3), Color.gray.opacity(0.2)]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                          )
                    )
                    .frame(width: 60, height: 60)
                
                Text(achievement.emoji)
                    .font(.system(size: 32))
                    .opacity(achievement.isUnlocked ? 1.0 : 0.5)
            }
            
            // Content
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(achievement.title)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(achievement.isUnlocked ? .bloomPrimary : .gray)
                    
                    Spacer()
                    
                    if achievement.isUnlocked {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(.bloomAccent)
                            .font(.system(size: 20))
                    }
                }
                
                Text(achievement.description)
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
                
                if achievement.isUnlocked, let date = achievement.unlockedDate {
                    Text("Unlocked \(formatDate(date))")
                        .font(.system(size: 12))
                        .foregroundColor(.bloomAccent)
                } else {
                    Text("Requirement: \(achievement.requirement)")
                        .font(.system(size: 12))
                        .foregroundColor(.gray)
                }
            }
        }
        .padding(16)
        .background(achievement.isUnlocked ? Color.white : Color.gray.opacity(0.05))
        .cornerRadius(12)
        .shadow(color: achievement.isUnlocked ? Color.bloomAccent.opacity(0.2) : Color.clear, radius: 4, x: 0, y: 2)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(achievement.isUnlocked ? Color.bloomAccent.opacity(0.3) : Color.clear, lineWidth: 1)
        )
    }
    
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        return formatter.string(from: date)
    }
}

#Preview {
    NavigationView {
        AchievementsView()
    }
}
