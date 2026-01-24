//
//  AchievementUnlockedView.swift
//  68BloomDaily
//
//  Created by Роман Главацкий on 24.01.2026.
//

import SwiftUI

struct AchievementUnlockedView: View {
    let achievement: Achievement
    @Binding var isPresented: Bool
    
    var body: some View {
        ZStack {
            Color.black.opacity(0.4)
                .ignoresSafeArea()
                .onTapGesture {
                    isPresented = false
                }
            
            VStack(spacing: 24) {
                // Celebration Animation
                Text("🎉")
                    .font(.system(size: 80))
                    .scaleEffect(isPresented ? 1.0 : 0.5)
                    .animation(.spring(response: 0.6, dampingFraction: 0.6), value: isPresented)
                
                Text("Achievement Unlocked!")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(.bloomPrimary)
                
                // Achievement Card
                VStack(spacing: 16) {
                    Text(achievement.emoji)
                        .font(.system(size: 60))
                    
                    Text(achievement.title)
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.bloomPrimary)
                        .multilineTextAlignment(.center)
                    
                    Text(achievement.description)
                        .font(.system(size: 14))
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                }
                .padding(24)
                .background(Color.white)
                .cornerRadius(20)
                .shadow(color: Color.black.opacity(0.2), radius: 20, x: 0, y: 10)
                .padding(.horizontal, 40)
                
                Button(action: {
                    isPresented = false
                }) {
                    Text("Awesome!")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(
                            LinearGradient(
                                gradient: Gradient(colors: [Color.bloomAccent, Color.bloomPrimary]),
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(12)
                }
                .padding(.horizontal, 40)
            }
            .scaleEffect(isPresented ? 1.0 : 0.8)
            .opacity(isPresented ? 1.0 : 0.0)
            .animation(.spring(response: 0.5, dampingFraction: 0.7), value: isPresented)
        }
    }
}

#Preview {
    AchievementUnlockedView(
        achievement: Achievement(
            id: "test",
            title: "Week Warrior",
            description: "Complete rituals for 7 days in a row",
            emoji: "💪",
            type: .streak,
            requirement: 7,
            isUnlocked: true
        ),
        isPresented: .constant(true)
    )
}
